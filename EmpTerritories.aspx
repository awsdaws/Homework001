<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EmpTerritories.aspx.cs" Inherits="Midterm01.EmpTerritories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    /* 地中海風配色方案 */
    :root {
        --med-blue: #0077be;      /* 經典海藍 */
        --light-blue: #e3f2fd;    /* 淺天藍背景 */
        --accent-gold: #f4d03f;   /* 陽光金 (點綴) */
        --white: #ffffff;
        --text-dark: #2c3e50;
    }

    .med-container {
        font-family: "Microsoft JhengHei", Arial, sans-serif;
        color: var(--text-dark);
        background-color: #fcfcfc;
        padding: 20px;
        border-radius: 12px;
    }

    /* 搜尋區塊 */
    .search-panel {
        background: var(--light-blue);
        padding: 20px;
        border-radius: 10px;
        border-left: 6px solid var(--med-blue);
        margin-bottom: 30px;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .search-label {
        font-weight: bold;
        color: var(--med-blue);
    }

    .med-input {
        padding: 8px 12px;
        border: 1px solid #b0bec5;
        border-radius: 4px;
        outline: none;
    }

    .med-btn {
        background: var(--med-blue);
        color: white;
        border: none;
        padding: 8px 25px;
        border-radius: 20px;
        cursor: pointer;
        transition: all 0.3s;
        font-weight: bold;
    }

    .med-btn:hover {
        background: #005a91;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        transform: translateY(-1px);
    }

    /* GridView 表格美化 */
    .med-grid {
        width: 100%;
        border-collapse: separate !important;
        border-spacing: 0;
        border: none !important;
        box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        border-radius: 10px;
        overflow: hidden;
    }

    .med-grid th {
        background-color: var(--med-blue) !important;
        color: white !important;
        padding: 15px !important;
        font-size: 1.05rem;
        border: none !important;
        text-align: left;
    }

    .med-grid td {
        padding: 12px 15px !important;
        border-bottom: 1px solid #eee !important;
        background-color: white;
    }

    .med-grid tr:hover td {
        background-color: #f0f8ff !important;
    }

    /* 下拉選單樣式 */
    .med-dropdown {
        padding: 6px;
        border-radius: 4px;
        border: 1px solid #ddd;
        color: var(--text-dark);
    }

    /* 唯讀下拉選單的特殊外觀 */
    .med-dropdown:disabled {
        background-color: transparent;
        border: none;
        color: #555;
        -webkit-appearance: none;
        -moz-appearance: none;
        appearance: none;
    }
</style>

<div class="med-container">
    <h2 style="color: var(--med-blue); border-bottom: 2px solid var(--light-blue); padding-bottom: 10px;">員工轄區管理</h2>

    <!-- 搜尋區塊 -->
    <div class="search-panel">
        <span class="search-label">員工編號：</span>
        <asp:TextBox ID="TextBox1" runat="server" CssClass="med-input" placeholder="請輸入編號..."></asp:TextBox>
        <asp:Button ID="Button1" runat="server" Text="查詢資料" OnClick="Button1_Click" CssClass="med-btn" />
    </div>

    <!-- GridView 資料展示 -->
    <asp:GridView ID="GridView1" runat="server"
        DataSourceID="SqlDataSource1"
        DataKeyNames="EmployeeID, TerritoryID"
        AutoGenerateColumns="False"
        AutoGenerateEditButton="True"
        OnRowUpdating="GridView1_RowUpdating"
        OnRowDataBound="GridView1_RowDataBound"
        CssClass="med-grid">

        <Columns>
            <asp:BoundField DataField="EmployeeID" HeaderText="員工編號" ReadOnly="True" />

            <asp:TemplateField HeaderText="全名">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSource2"
                        DataTextField="fullname"
                        DataValueField="EmployeeID"
                        SelectedValue='<%# Bind("EmployeeID") %>'>
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <span style="font-weight: 600;"><%# Eval("fullname") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="區域 (Territory)">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSource3"
                        DataTextField="TerritoryDescription"
                        DataValueField="TerritoryID"
                        SelectedValue='<%# Bind("TerritoryID") %>'>
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:DropDownList ID="DropDownList3" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSource3"
                        DataTextField="TerritoryDescription"
                        DataValueField="TerritoryID"
                        Enabled="False"
                        SelectedValue='<%# Bind("TerritoryID") %>'>
                    </asp:DropDownList>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="地區 (Region)">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList4" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSource4"
                        DataTextField="RegionDescription"
                        DataValueField="RegionID"
                        SelectedValue='<%# Bind("RegionID") %>'>
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:DropDownList ID="DropDownList5" runat="server" CssClass="med-dropdown"
                        DataSourceID="SqlDataSource4"
                        DataTextField="RegionDescription"
                        DataValueField="RegionID"
                        Enabled="False"
                        SelectedValue='<%# Bind("RegionID") %>'>
                    </asp:DropDownList>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>
</div>

<!-- 資料來源保持不變 -->
<asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    SelectCommand="SELECT et.EmployeeID, e.FirstName + ' ' + e.LastName AS fullname, et.TerritoryID, t.RegionID FROM EmployeeTerritories et JOIN Employees e ON et.EmployeeID = e.EmployeeID JOIN Territories t ON et.TerritoryID = t.TerritoryID WHERE et.EmployeeID = @EmployeeID">
    <SelectParameters>
        <asp:ControlParameter ControlID="TextBox1" Name="EmployeeID" PropertyName="Text" Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSource2" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    SelectCommand="SELECT EmployeeID, FirstName + ' ' + LastName AS fullname FROM Employees">
</asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSource3" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    SelectCommand="SELECT TerritoryID, TerritoryDescription FROM Territories">
</asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSource4" runat="server"
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    SelectCommand="SELECT RegionID, RegionDescription FROM Region">
</asp:SqlDataSource>

</asp:Content>