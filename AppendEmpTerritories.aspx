<%@ Page Title="新增員工區域" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AppendEmpTerritories.aspx.cs" Inherits="Midterm01.AppendEmpTerritories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    /* 地中海風配色方案 */
    :root {
        --med-blue: #0077be;      /* 經典海藍 */
        --light-blue: #e3f2fd;    /* 淺天藍背景 */
        --white: #ffffff;
        --text-dark: #2c3e50;
        --bg-soft: #f4f7f6;
    }

    /* 容器樣式 - 配合 MasterPage 佈局 */
    .med-wrapper {
        display: flex;
        justify-content: center;
        padding-top: 40px;
        padding-bottom: 40px;
    }

    .med-card {
        background: var(--white);
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        width: 100%;
        max-width: 500px;
        border-top: 8px solid var(--med-blue);
    }

    h2.med-title {
        color: var(--med-blue);
        text-align: center;
        margin-bottom: 30px;
        letter-spacing: 1px;
        font-weight: bold;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-label {
        display: block;
        font-weight: bold;
        margin-bottom: 8px;
        color: var(--text-dark);
    }

    /* 下拉選單樣式 */
    .med-dropdown {
        width: 100%;
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #ced4da;
        color: var(--text-dark);
        background-color: #fff;
        transition: border-color 0.2s;
    }

    .med-dropdown:focus {
        border-color: var(--med-blue);
        outline: none;
        box-shadow: 0 0 0 3px rgba(0, 119, 190, 0.1);
    }

    /* 按鈕樣式 */
    .btn-container {
        text-align: center;
        margin-top: 30px;
    }

    .med-btn-insert {
        background: var(--med-blue);
        color: white;
        border: none;
        padding: 12px 40px;
        border-radius: 25px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        transition: all 0.3s;
        width: 100%;
    }

    .med-btn-insert:hover {
        background: #005a91;
        box-shadow: 0 5px 15px rgba(0, 119, 190, 0.3);
        transform: translateY(-2px);
    }
</style>

<div class="med-wrapper">
    <div class="med-card">
        <h2 class="med-title">新增員工負責區域</h2>

        <asp:FormView ID="FormView1" runat="server" DefaultMode="Insert"
            OnItemInserting="FormView1_ItemInserting" Width="100%">

            <InsertItemTemplate>
                <div class="form-group">
                    <asp:Label runat="server" AssociatedControlID="ddlEmp" CssClass="form-label">負責員工：</asp:Label>
                    <asp:DropDownList ID="ddlEmp" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSourceEmp"
                        DataTextField="fullname"
                        DataValueField="EmployeeID">
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <asp:Label runat="server" AssociatedControlID="ddlTerr" CssClass="form-label">指派區域：</asp:Label>
                    <asp:DropDownList ID="ddlTerr" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSourceTerr"
                        DataTextField="TerritoryDescription"
                        DataValueField="TerritoryID">
                    </asp:DropDownList>
                </div>

                <div class="btn-container">
                    <asp:Button ID="btnInsert" runat="server"
                        CommandName="Insert" Text="確認新增項目" CssClass="med-btn-insert" />
                </div>
            </InsertItemTemplate>

        </asp:FormView>
    </div>
</div>

<!-- 資料來源保持不變，放置於 Content 內 -->
<asp:SqlDataSource ID="SqlDataSourceEmp" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    SelectCommand="SELECT EmployeeID, FirstName + ' ' + LastName AS fullname FROM Employees">
</asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSourceTerr" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    SelectCommand="SELECT TerritoryID, TerritoryDescription FROM Territories">
</asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSourceInsert" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>">
</asp:SqlDataSource>

</asp:Content>