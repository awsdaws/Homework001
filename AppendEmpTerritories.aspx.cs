using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Midterm01
{
    public partial class AppendEmpTerritories : System.Web.UI.Page
    {
        protected void FormView1_ItemInserting(object sender, FormViewInsertEventArgs e)
        {
            FormViewRow row = FormView1.Row;

            DropDownList ddlEmp = (DropDownList)row.FindControl("ddlEmp");
            DropDownList ddlTerr = (DropDownList)row.FindControl("ddlTerr");

            int empId = Convert.ToInt32(ddlEmp.SelectedValue);
            string terrId = ddlTerr.SelectedValue;

            string connStr = ConfigurationManager.ConnectionStrings["NorthwindConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

               
                SqlCommand checkCmd = new SqlCommand(@"
                    SELECT COUNT(*) 
                    FROM EmployeeTerritories
                    WHERE EmployeeID=@EmpID AND TerritoryID=@TerrID", conn);

                checkCmd.Parameters.AddWithValue("@EmpID", empId);
                checkCmd.Parameters.AddWithValue("@TerrID", terrId);

                int count = (int)checkCmd.ExecuteScalar();

                if (count > 0)
                {
                    Response.Write("<script>alert('該員工已經有這個 Territory！');</script>");
                    e.Cancel = true;
                    return;
                }

               
                SqlCommand insertCmd = new SqlCommand(@"
                    INSERT INTO EmployeeTerritories(EmployeeID, TerritoryID)
                    VALUES(@EmpID, @TerrID)", conn);

                insertCmd.Parameters.AddWithValue("@EmpID", empId);
                insertCmd.Parameters.AddWithValue("@TerrID", terrId);

                insertCmd.ExecuteNonQuery();
            }

            FormView1.ChangeMode(FormViewMode.Insert);
        }
    }
}