using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Midterm01
{
    public partial class EmpTerritories : System.Web.UI.Page
    {
        protected void Button1_Click(object sender, EventArgs e)
        {
            GridView1.DataBind();
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow &&
                (e.Row.RowState & DataControlRowState.Edit) > 0)
            {
                DropDownList ddl = (DropDownList)e.Row.FindControl("DropDownList2");

                int empId = Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "EmployeeID"));
                string current = DataBinder.Eval(e.Row.DataItem, "TerritoryID").ToString();

                HashSet<string> used = new HashSet<string>();

                string connStr = ConfigurationManager.ConnectionStrings["NorthwindConnectionString"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(
                        "SELECT TerritoryID FROM EmployeeTerritories WHERE EmployeeID=@EmpID", conn);

                    cmd.Parameters.AddWithValue("@EmpID", empId);

                    SqlDataReader dr = cmd.ExecuteReader();
                    while (dr.Read())
                    {
                        used.Add(dr["TerritoryID"].ToString());
                    }
                }

                for (int i = ddl.Items.Count - 1; i >= 0; i--)
                {
                    string val = ddl.Items[i].Value;

                    if (used.Contains(val) && val != current)
                    {
                        ddl.Items.RemoveAt(i);
                    }
                }
            }
        }


        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = GridView1.Rows[e.RowIndex];

            int oldEmp = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Values["EmployeeID"]);
            string oldTerr = GridView1.DataKeys[e.RowIndex].Values["TerritoryID"].ToString();

            DropDownList ddlEmp = (DropDownList)row.FindControl("DropDownList1");
            DropDownList ddlTerr = (DropDownList)row.FindControl("DropDownList2");
            DropDownList ddlReg = (DropDownList)row.FindControl("DropDownList4");

            int newEmp = Convert.ToInt32(ddlEmp.SelectedValue);
            string newTerr = ddlTerr.SelectedValue;
            int newReg = Convert.ToInt32(ddlReg.SelectedValue);

            string connStr = ConfigurationManager.ConnectionStrings["NorthwindConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction tran = conn.BeginTransaction();

                try
                {
                    SqlCommand cmd = new SqlCommand(@"
IF NOT EXISTS (
    SELECT 1 FROM EmployeeTerritories 
    WHERE EmployeeID=@NewEmp AND TerritoryID=@NewTerr
)
BEGIN
    DELETE FROM EmployeeTerritories 
    WHERE EmployeeID=@OldEmp AND TerritoryID=@OldTerr

    INSERT INTO EmployeeTerritories(EmployeeID, TerritoryID)
    VALUES(@NewEmp, @NewTerr)

    UPDATE Territories
    SET RegionID=@Reg
    WHERE TerritoryID=@NewTerr
END
ELSE
BEGIN
    RAISERROR('EXISTS',16,1)
END
", conn, tran);

                    cmd.Parameters.AddWithValue("@NewEmp", newEmp);
                    cmd.Parameters.AddWithValue("@NewTerr", newTerr);
                    cmd.Parameters.AddWithValue("@OldEmp", oldEmp);
                    cmd.Parameters.AddWithValue("@OldTerr", oldTerr);
                    cmd.Parameters.AddWithValue("@Reg", newReg);

                    cmd.ExecuteNonQuery();
                    tran.Commit();
                }
                catch
                {
                    tran.Rollback();
                    Response.Write("<script>alert('資料已存在！');</script>");
                    e.Cancel = true;
                    return;
                }
            }

            GridView1.EditIndex = -1;
            GridView1.DataBind();
            e.Cancel = true;
        }
    }
}