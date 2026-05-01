<%@ Page Title="員工資料管理" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Emp.aspx.cs" Inherits="Midterm01.Emp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 地中海風格自定義樣式 -->
    <style>
        :root {
            --med-blue: #0056b3;
            --med-light-blue: #e7f1ff;
            --med-white: #ffffff;
            --med-accent: #00a8cc;
            --med-border: #dee2e6;
        }

        body {
            background-color: #f8f9fa;
        }

        .med-container {
            padding: 2rem;
            background: var(--med-white);
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin-top: 2rem;
            border-top: 6px solid var(--med-blue);
        }

        .med-header {
            color: var(--med-blue);
            font-weight: 700;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            border-bottom: 2px solid var(--med-light-blue);
            padding-bottom: 0.5rem;
        }

        /* 搜尋區塊 */
        .search-section {
            background-color: var(--med-light-blue);
            padding: 1.5rem;
            border-radius: 10px;
            margin-bottom: 2rem;
        }

        /* GridView 樣式優化 */
        .table-responsive {
            border-radius: 10px;
            overflow: hidden;
        }

        .med-grid {
            border-collapse: collapse !important;
            margin-bottom: 0;
        }

        .med-grid th {
            background-color: var(--med-blue) !important;
            color: white !important;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 0.9rem;
            padding: 12px !important;
            border: none !important;
        }

        .med-grid td {
            vertical-align: middle !important;
            padding: 10px !important;
            background-color: white;
            border-bottom: 1px solid var(--med-light-blue);
        }

        .med-grid tr:hover td {
            background-color: #f0f7ff !important;
        }

        /* 按鈕優化 */
        .btn-med {
            background-color: var(--med-blue);
            color: white;
            border-radius: 50px;
            padding: 0.4rem 1.5rem;
            transition: all 0.3s;
        }

        .btn-med:hover {
            background-color: var(--med-accent);
            color: white;
            transform: translateY(-1px);
        }

        /* 分頁樣式 */
        .med-grid .pagination-grid td {
            border: none;
            padding: 5px !important;
        }

        .med-grid .pagination-grid a, 
        .med-grid .pagination-grid span {
            display: block;
            padding: 5px 12px;
            border-radius: 5px;
            text-decoration: none;
            background: white;
            border: 1px solid var(--med-blue);
            color: var(--med-blue);
        }

        .med-grid .pagination-grid span {
            background: var(--med-blue);
            color: white;
        }

        /* 修正 ASP.NET 控制項寬度 */
        .form-control-inline {
            display: inline-block;
            width: auto;
        }
    </style>

    <div class="container">
        <div class="med-container">
            <h2 class="med-header">
                <i class="bi bi-people-fill me-2"></i>員工資料查詢系統
            </h2>

            <!-- 查詢區域 -->
            <div class="search-section shadow-sm">
                <div class="row g-3 align-items-center">
                    <div class="col-auto">
                        <label for="TextBox1" class="col-form-label fw-bold text-secondary">員工 ID：</label>
                    </div>
                    <div class="col-auto">
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="請輸入編號..."></asp:TextBox>
                    </div>
                    <div class="col-auto">
                        <asp:Button ID="Button1" runat="server" Text="立即查詢" CssClass="btn btn-med" />
                    </div>
                </div>
            </div>

            <!-- 數據展示區域 -->
            <div class="table-responsive shadow-sm">
            </div>
        </div>
    </div>

    <!-- 數據源保持不變 (隱藏不佔空間) -->
    <div style="display:none">
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" 
            SelectCommand="SELECT [EmployeeID], [LastName], [FirstName], [Title], [TitleOfCourtesy], CONVERT(VARCHAR(10),BirthDate,111)as BirthDate, CONVERT(VARCHAR(10),HireDate,111)as HireDate, [Address], [City], [Region], [PostalCode], [Country], [HomePhone], [Extension], [Notes], [ReportsTo] FROM [Employees] WHERE ([EmployeeID] = @EmployeeID OR @EmployeeID IS NULL)" 
            DeleteCommand="DELETE FROM [Employees] WHERE [EmployeeID] = @EmployeeID" 
            InsertCommand="INSERT INTO [Employees] ([LastName], [FirstName], [Title], [TitleOfCourtesy], [BirthDate], [HireDate], [Address], [City], [Region], [PostalCode], [Country], [HomePhone], [Extension], [Notes], [ReportsTo]) VALUES (@LastName, @FirstName, @Title, @TitleOfCourtesy, @BirthDate, @HireDate, @Address, @City, @Region, @PostalCode, @Country, @HomePhone, @Extension, @Notes, @ReportsTo)" 
            UpdateCommand="UPDATE [Employees] SET [LastName] = @LastName, [FirstName] = @FirstName, [Title] = @Title, [TitleOfCourtesy] = @TitleOfCourtesy, [BirthDate] = @BirthDate, [HireDate] = @HireDate, [Address] = @Address, [City] = @City, [Region] = @Region, [PostalCode] = @PostalCode, [Country] = @Country, [HomePhone] = @HomePhone, [Extension] = @Extension, [Notes] = @Notes, [ReportsTo] = @ReportsTo WHERE [EmployeeID] = @EmployeeID">
            <DeleteParameters><asp:Parameter Name="EmployeeID" Type="Int32" /></DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="LastName" Type="String" /><asp:Parameter Name="FirstName" Type="String" />
                <asp:Parameter Name="Title" Type="String" /><asp:Parameter Name="TitleOfCourtesy" Type="String" />
                <asp:Parameter Name="BirthDate" Type="DateTime" /><asp:Parameter Name="HireDate" Type="DateTime" />
                <asp:Parameter Name="Address" Type="String" /><asp:Parameter Name="City" Type="String" />
                <asp:Parameter Name="Region" Type="String" /><asp:Parameter Name="PostalCode" Type="String" />
                <asp:Parameter Name="Country" Type="String" /><asp:Parameter Name="HomePhone" Type="String" />
                <asp:Parameter Name="Extension" Type="String" /><asp:Parameter Name="Notes" Type="String" />
                <asp:Parameter Name="ReportsTo" Type="Int32" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="TextBox1" Name="EmployeeID" PropertyName="Text" Type="Int32" ConvertEmptyStringToNull="true" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="LastName" Type="String" /><asp:Parameter Name="FirstName" Type="String" />
                <asp:Parameter Name="Title" Type="String" /><asp:Parameter Name="TitleOfCourtesy" Type="String" />
                <asp:Parameter Name="BirthDate" Type="DateTime" /><asp:Parameter Name="HireDate" Type="DateTime" />
                <asp:Parameter Name="Address" Type="String" /><asp:Parameter Name="City" Type="String" />
                <asp:Parameter Name="Region" Type="String" /><asp:Parameter Name="PostalCode" Type="String" />
                <asp:Parameter Name="Country" Type="String" /><asp:Parameter Name="HomePhone" Type="String" />
                <asp:Parameter Name="Extension" Type="String" /><asp:Parameter Name="Notes" Type="String" />
                <asp:Parameter Name="ReportsTo" Type="Int32" /><asp:Parameter Name="EmployeeID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand=" select TitleOfCourtesy from dbo.Employees group by TitleOfCourtesy"></asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand=" select Title from dbo.Employees group by Title"></asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="SELECT [EmployeeID], ([LastName]+' '+[FirstName]) AS FullName FROM [Employees]"></asp:SqlDataSource>
    </div>
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" 
                    AutoGenerateColumns="False" DataKeyNames="EmployeeID" DataSourceID="SqlDataSource1"
                    CssClass="table med-grid" GridLines="None">
                    
                    <Columns>
                        <asp:CommandField ShowEditButton="True" 
                            ControlStyle-CssClass="btn btn-sm btn-outline-primary mb-1" 
                            HeaderText="編輯操作" />
                        
                        <asp:BoundField DataField="EmployeeID" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="EmployeeID" />
                        
                        <asp:TemplateField HeaderText="姓名" SortExpression="LastName">
                            <ItemTemplate>
                                <span class="fw-bold"><%# Eval("FirstName") %> <%# Eval("LastName") %></span>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <div class="mb-1"><asp:TextBox ID="txtFirstName" runat="server" Text='<%# Bind("FirstName") %>' CssClass="form-control form-control-sm" placeholder="名"></asp:TextBox></div>
                                <div><asp:TextBox ID="txtLastName" runat="server" Text='<%# Bind("LastName") %>' CssClass="form-control form-control-sm" placeholder="姓"></asp:TextBox></div>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="職稱" SortExpression="Title">
                            <EditItemTemplate>
                                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-select form-select-sm" DataSourceID="SqlDataSource3" DataTextField="Title" DataValueField="Title" SelectedValue='<%# Bind("Title") %>'>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <span class="badge bg-info text-dark"><%# Eval("Title") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="稱謂" SortExpression="TitleOfCourtesy">
                            <EditItemTemplate>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select form-select-sm" DataSourceID="SqlDataSource2" DataTextField="TitleOfCourtesy" DataValueField="TitleOfCourtesy" SelectedValue='<%# Bind("TitleOfCourtesy") %>'>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("TitleOfCourtesy") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="BirthDate" HeaderText="生日" SortExpression="BirthDate" DataFormatString="{0:yyyy/MM/dd}" />
                        <asp:BoundField DataField="HireDate" HeaderText="雇用日期" SortExpression="HireDate" DataFormatString="{0:yyyy/MM/dd}" />
                        
                        <asp:TemplateField HeaderText="地址/城市">
                            <ItemTemplate>
                                <small><%# Eval("Address") %>, <%# Eval("City") %></small>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtAddr" runat="server" Text='<%# Bind("Address") %>' CssClass="form-control form-control-sm mb-1"></asp:TextBox>
                                <asp:TextBox ID="txtCity" runat="server" Text='<%# Bind("City") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="直屬主管" SortExpression="ReportsTo">
                            <EditItemTemplate>
                                <asp:DropDownList ID="DropDownList3" runat="server" CssClass="form-select form-select-sm" DataSourceID="SqlDataSource4" DataTextField="FullName" DataValueField="EmployeeID" SelectedValue='<%# Bind("ReportsTo") %>'>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:DropDownList ID="DropDownList4" runat="server" CssClass="form-select form-select-sm border-0 bg-transparent" 
                                    DataSourceID="SqlDataSource4" DataTextField="FullName" DataValueField="EmployeeID" 
                                    SelectedValue='<%# Bind("ReportsTo") %>' AppendDataBoundItems="true" Enabled="False">
                                    <asp:ListItem Value=""></asp:ListItem>
                                </asp:DropDownList>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <PagerStyle CssClass="pagination-grid" HorizontalAlign="Center" />
                </asp:GridView>
            </asp:Content>

