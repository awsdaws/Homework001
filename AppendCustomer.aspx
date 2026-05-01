<%@ Page Title="新增客戶資料" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AppendCustomer.aspx.cs" Inherits="Midterm01.AppendCustomer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 地中海風格自定義樣式 (與主頁保持一致) -->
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

        .med-container {
            background: var(--med-white);
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 119, 182, 0.1);
            padding: 2.5rem;
            margin-top: 2rem;
            border-top: 6px solid var(--med-primary);
            max-width: 900px;
            margin-left: auto;
            margin-right: auto;
        }

        .med-header {
            border-bottom: 2px solid var(--med-light);
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            color: var(--med-primary);
            font-weight: 700;
            text-align: center;
        }

        /* 表單標籤與輸入框 */
        .form-group-label {
            font-weight: 600;
            color: var(--med-text);
            margin-bottom: 0.4rem;
            display: block;
        }

        .med-input {
            border: 1px solid var(--med-secondary);
            border-radius: 8px;
            padding: 10px 15px;
            transition: all 0.3s;
        }

        .med-input:focus {
            border-color: var(--med-primary);
            box-shadow: 0 0 0 0.25rem rgba(0, 119, 182, 0.15);
        }

        /* 按鈕區 */
        .btn-med-insert {
            background-color: var(--med-primary);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px 30px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-med-insert:hover {
            background-color: var(--med-text);
            color: white;
            transform: translateY(-2px);
        }

        .btn-med-cancel {
            background-color: #f8f9fa;
            color: #6c757d;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 12px 30px;
            margin-left: 10px;
            text-decoration: none;
        }

        .btn-med-cancel:hover {
            background-color: #e2e6ea;
            color: #495057;
        }
        
        .section-title {
            font-size: 1.1rem;
            color: var(--med-secondary);
            margin: 1.5rem 0 1rem 0;
            border-left: 4px solid var(--med-secondary);
            padding-left: 10px;
        }
    </style>

    <div class="container pb-5">
        <div class="med-container">
            <h2 class="med-header">
                <i class="bi bi-person-plus-fill me-2"></i> 新增客戶資料卡
            </h2>

            <asp:FormView ID="FormView1" runat="server" DataKeyNames="CustomerID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                <InsertItemTemplate>
                    <div class="row g-4">
                        <!-- 核心識別區 -->
                        <div class="col-12">
                            <div class="section-title">基礎識別</div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">客戶編號 (CustomerID)</label>
                            <asp:TextBox ID="CustomerIDTextBox" runat="server" Text='<%# Bind("CustomerID") %>' CssClass="form-control med-input" placeholder="例如: ABCDE" maxlength="5" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">公司名稱 (CompanyName)</label>
                            <asp:TextBox ID="CompanyNameTextBox" runat="server" Text='<%# Bind("CompanyName") %>' CssClass="form-control med-input" placeholder="公司全名" />
                        </div>

                        <!-- 聯絡資訊區 -->
                        <div class="col-12">
                            <div class="section-title">聯絡人資訊</div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">聯絡人姓名 (ContactName)</label>
                            <asp:TextBox ID="ContactNameTextBox" runat="server" Text='<%# Bind("ContactName") %>' CssClass="form-control med-input" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">職稱 (ContactTitle)</label>
                            <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource2" DataTextField="ContactTitle" DataValueField="ContactTitle" SelectedValue='<%# Bind("ContactTitle") %>' CssClass="form-select med-input">
                            </asp:DropDownList>
                        </div>

                        <!-- 地址區 -->
                        <div class="col-12">
                            <div class="section-title">地理位置</div>
                        </div>
                        <div class="col-12">
                            <label class="form-group-label">詳細地址 (Address)</label>
                            <asp:TextBox ID="AddressTextBox" runat="server" Text='<%# Bind("Address") %>' CssClass="form-control med-input" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-group-label">城市 (City)</label>
                            <asp:TextBox ID="CityTextBox" runat="server" Text='<%# Bind("City") %>' CssClass="form-control med-input" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-group-label">地區 (Region)</label>
                            <asp:TextBox ID="RegionTextBox" runat="server" Text='<%# Bind("Region") %>' CssClass="form-control med-input" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-group-label">郵遞區號 (PostalCode)</label>
                            <asp:TextBox ID="PostalCodeTextBox" runat="server" Text='<%# Bind("PostalCode") %>' CssClass="form-control med-input" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">國家 (Country)</label>
                            <asp:TextBox ID="CountryTextBox" runat="server" Text='<%# Bind("Country") %>' CssClass="form-control med-input" />
                        </div>

                        <!-- 通訊區 -->
                        <div class="col-12">
                            <div class="section-title">通訊聯繫</div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">電話 (Phone)</label>
                            <asp:TextBox ID="PhoneTextBox" runat="server" Text='<%# Bind("Phone") %>' CssClass="form-control med-input" placeholder="(02) 1234-5678" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-group-label">傳真 (Fax)</label>
                            <asp:TextBox ID="FaxTextBox" runat="server" Text='<%# Bind("Fax") %>' CssClass="form-control med-input" />
                        </div>

                        <!-- 操作按鈕 -->
                        <div class="col-12 text-center mt-5 pb-3">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="<i class='bi bi-check-lg'></i> 確認新增" CssClass="btn btn-med-insert shadow-sm" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="取消返回" CssClass="btn-med-cancel shadow-sm" />
                        </div>
                    </div>
                </InsertItemTemplate>

                <EditItemTemplate>
                    <!-- 保持基本結構以防切換模式 -->
                    <div class="p-3 border rounded">
                        ID: <asp:Label ID="CustomerIDLabel1" runat="server" Text='<%# Eval("CustomerID") %>' CssClass="fw-bold" /><br />
                        公司: <asp:TextBox ID="CompanyNameTextBox" runat="server" Text='<%# Bind("CompanyName") %>' CssClass="form-control mt-1" /><br />
                        <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="更新" CssClass="btn btn-primary btn-sm" />
                        <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="取消" CssClass="btn btn-secondary btn-sm" />
                    </div>
                </EditItemTemplate>

                <ItemTemplate>
                    <!-- 預覽模式樣式 -->
                    <div class="alert alert-info">
                        <strong>目前檢視客戶：</strong> <asp:Label ID="CustomerIDLabel" runat="server" Text='<%# Eval("CustomerID") %>' /> - <asp:Label ID="CompanyNameLabel" runat="server" Text='<%# Bind("CompanyName") %>' /><br />
                        <asp:LinkButton ID="EditButton" runat="server" CommandName="Edit" Text="編輯" CssClass="btn btn-outline-primary btn-sm mt-2" />
                        <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="新增" CssClass="btn btn-primary btn-sm mt-2" />
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <!-- 原始資料庫設定區 (完全保留不更動) -->
    <div style="display:none">
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" DeleteCommand="DELETE FROM [Customers] WHERE [CustomerID] = @CustomerID" InsertCommand="INSERT INTO [Customers] ([CustomerID], [CompanyName], [ContactName], [ContactTitle], [Address], [City], [Region], [PostalCode], [Country], [Phone], [Fax]) VALUES (@CustomerID, @CompanyName, @ContactName, @ContactTitle, @Address, @City, @Region, @PostalCode, @Country, @Phone, @Fax)" SelectCommand="SELECT * FROM [Customers]" UpdateCommand="UPDATE [Customers] SET [CompanyName] = @CompanyName, [ContactName] = @ContactName, [ContactTitle] = @ContactTitle, [Address] = @Address, [City] = @City, [Region] = @Region, [PostalCode] = @PostalCode, [Country] = @Country, [Phone] = @Phone, [Fax] = @Fax WHERE [CustomerID] = @CustomerID">
            <DeleteParameters><asp:Parameter Name="CustomerID" Type="String" /></DeleteParameters>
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
            <UpdateParameters>
                <asp:Parameter Name="CompanyName" Type="String" /><asp:Parameter Name="ContactName" Type="String" /><asp:Parameter Name="ContactTitle" Type="String" /><asp:Parameter Name="Address" Type="String" /><asp:Parameter Name="City" Type="String" /><asp:Parameter Name="Region" Type="String" /><asp:Parameter Name="PostalCode" Type="String" /><asp:Parameter Name="Country" Type="String" /><asp:Parameter Name="Phone" Type="String" /><asp:Parameter Name="Fax" Type="String" /><asp:Parameter Name="CustomerID" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="select ContactTitle FROM [Northwind].[dbo].[Customers] group by ContactTitle"></asp:SqlDataSource>
    </div>

</asp:Content>