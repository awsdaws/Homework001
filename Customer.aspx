<%@ Page Title="客戶資料管理" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Customer.aspx.cs" Inherits="Midterm01.Customer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 地中海風格自定義樣式 (Bootstrap 5.2.3 延伸) -->
    <style>
        :root {
            --med-primary: #0077b6; /* 希臘深藍 */
            --med-secondary: #00b4d8; /* 蔚藍海 */
            --med-light: #caf0f8; /* 淺藍天 */
            --med-white: #ffffff;
            --med-bg: #f8fbfd;
            --med-text: #023e8a;
        }

        body {
            background-color: var(--med-bg);
            color: var(--med-text);
        }

        /* 容器卡片樣式 */
        .med-container {
            background: var(--med-white);
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 119, 182, 0.1);
            padding: 2rem;
            margin-top: 2rem;
            border-top: 6px solid var(--med-primary);
        }

        .med-header {
            border-bottom: 2px solid var(--med-light);
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            color: var(--med-primary);
            font-weight: 700;
            display: flex;
            align-items: center;
        }

        /* 搜尋區塊優化 */
        .search-section {
            background: var(--med-light);
            padding: 1.5rem;
            border-radius: 12px;
            margin-bottom: 2rem;
        }

        /* 表格樣式美化 */
        .table-responsive {
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid #e0eef5;
        }

        .grid-view-custom {
            width: 100% !important;
            margin-bottom: 0 !important;
        }

        .grid-view-custom th {
            background-color: var(--med-primary) !important;
            color: white !important;
            border: none !important;
            padding: 12px 15px !important;
            font-weight: 500;
            text-align: center;
        }

        .grid-view-custom td {
            padding: 10px 15px !important;
            border-bottom: 1px solid #f0f7fa !important;
            vertical-align: middle !important;
            font-size: 0.95rem;
        }

        .grid-view-custom tr:hover td {
            background-color: #f0faff;
        }

        /* 修正編輯模式下的輸入框樣式，避免看起來像空白 */
        .grid-view-custom input[type="text"], 
        .grid-view-custom select {
            width: 100%;
            padding: 5px 10px;
            border: 1px solid var(--med-secondary);
            border-radius: 6px;
            background-color: #fff;
            color: #333;
        }

        /* 按鈕樣式 */
        .btn-med {
            background-color: var(--med-primary);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 8px 20px;
            transition: all 0.3s;
        }

        .btn-med:hover {
            background-color: var(--med-text);
            color: white;
            transform: translateY(-1px);
        }

        /* 分頁連結樣式 */
        .pager-style td {
            border: none !important;
            padding: 15px 0 !important;
        }

        .pager-style table {
            margin: 0 auto;
        }

        .pager-style a, .pager-style span {
            display: inline-block;
            padding: 6px 12px;
            margin: 0 4px;
            border-radius: 6px;
            text-decoration: none;
            border: 1px solid var(--med-primary);
        }

        .pager-style a { color: var(--med-primary); }
        .pager-style span { background: var(--med-primary); color: white; }
    </style>

    <div class="container pb-5">
        <div class="med-container">
            <h2 class="med-header">
                <i class="bi bi-water me-2"></i> 客戶資料管理系統
            </h2>

            <!-- 搜尋區 -->
            <div class="search-section shadow-sm">
                <div class="row g-3 align-items-center">
                    <div class="col-auto">
                        <label class="fw-bold">客戶代碼搜尋：</label>
                    </div>
                    <div class="col-md-4">
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="輸入 CustomerID..."></asp:TextBox>
                    </div>
                    <div class="col-auto">
                        <asp:Button ID="Button1" runat="server" Text="立即查詢" CssClass="btn btn-med shadow-sm" />
                    </div>
                </div>
            </div>

            <!-- 資料顯示區 -->
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" 
                    AutoGenerateColumns="False" DataKeyNames="CustomerID" DataSourceID="SqlDataSource1" 
                    PageSize="8" CssClass="table grid-view-custom">
                    
                    <Columns>
                        <asp:CommandField ShowEditButton="True" ButtonType="Link" 
                            ControlStyle-CssClass="btn btn-sm btn-outline-primary text-decoration-none" />
                        
                        <asp:BoundField DataField="CustomerID" HeaderText="客戶編號" ReadOnly="True" SortExpression="CustomerID" />
                        <asp:BoundField DataField="CompanyName" HeaderText="公司名稱" SortExpression="CompanyName" />
                        <asp:BoundField DataField="ContactName" HeaderText="聯絡人" SortExpression="ContactName" />
                        
                        <asp:TemplateField HeaderText="職稱" SortExpression="ContactTitle">
                            <EditItemTemplate>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select form-select-sm" 
                                    DataSourceID="SqlDataSource2" DataTextField="ContactTitle" DataValueField="ContactTitle" 
                                    SelectedValue='<%# Bind("ContactTitle") %>'>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-select form-select-sm" 
                                    DataSourceID="SqlDataSource2" DataTextField="ContactTitle" DataValueField="ContactTitle" 
                                    Enabled="False" SelectedValue='<%# Bind("ContactTitle") %>'>
                                </asp:DropDownList>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Address" HeaderText="地址" SortExpression="Address" />
                        <asp:BoundField DataField="City" HeaderText="城市" SortExpression="City" />
                        <asp:BoundField DataField="Region" HeaderText="地區" SortExpression="Region" />
                        <asp:BoundField DataField="PostalCode" HeaderText="郵遞區號" SortExpression="PostalCode" />
                        <asp:BoundField DataField="Country" HeaderText="國家" SortExpression="Country" />
                        <asp:BoundField DataField="Phone" HeaderText="電話" SortExpression="Phone" />
                        <asp:BoundField DataField="Fax" HeaderText="傳真" SortExpression="Fax" />
                    </Columns>

                    <PagerStyle CssClass="pager-style" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="text-center" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- 原始資料庫設定區 (完全保留不更動) -->
    <div style="display:none">
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" DeleteCommand="DELETE FROM [Customers] WHERE [CustomerID] = @CustomerID" InsertCommand="INSERT INTO [Customers] ([CustomerID], [CompanyName], [ContactName], [ContactTitle], [Address], [City], [Region], [PostalCode], [Country], [Phone], [Fax]) VALUES (@CustomerID, @CompanyName, @ContactName, @ContactTitle, @Address, @City, @Region, @PostalCode, @Country, @Phone, @Fax)" SelectCommand="SELECT * FROM [Customers] WHERE ([CustomerID] = @CustomerID)" UpdateCommand="UPDATE [Customers] SET [CompanyName] = @CompanyName, [ContactName] = @ContactName, [ContactTitle] = @ContactTitle, [Address] = @Address, [City] = @City, [Region] = @Region, [PostalCode] = @PostalCode, [Country] = @Country, [Phone] = @Phone, [Fax] = @Fax WHERE [CustomerID] = @CustomerID">
            <DeleteParameters>
                <asp:Parameter Name="CustomerID" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="CustomerID" Type="String" />
                <asp:Parameter Name="CompanyName" Type="String" />
                <asp:Parameter Name="ContactName" Type="String" />
                <asp:Parameter Name="ContactTitle" Type="String" />
                <asp:Parameter Name="Address" Type="String" />
                <asp:Parameter Name="City" Type="String" />
                <asp:Parameter Name="Region" Type="String" />
                <asp:Parameter Name="PostalCode" Type="String" />
                <asp:Parameter Name="Country" Type="String" />
                <asp:Parameter Name="Phone" Type="String" />
                <asp:Parameter Name="Fax" Type="String" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="TextBox1" Name="CustomerID" PropertyName="Text" Type="String" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="CompanyName" Type="String" />
                <asp:Parameter Name="ContactName" Type="String" />
                <asp:Parameter Name="ContactTitle" Type="String" />
                <asp:Parameter Name="Address" Type="String" />
                <asp:Parameter Name="City" Type="String" />
                <asp:Parameter Name="Region" Type="String" />
                <asp:Parameter Name="PostalCode" Type="String" />
                <asp:Parameter Name="Country" Type="String" />
                <asp:Parameter Name="Phone" Type="String" />
                <asp:Parameter Name="Fax" Type="String" />
                <asp:Parameter Name="CustomerID" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="select ContactTitle FROM [Northwind].[dbo].[Customers] group by ContactTitle"></asp:SqlDataSource>
    </div>

</asp:Content>