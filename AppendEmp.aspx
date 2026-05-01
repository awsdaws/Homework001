<%@ Page Title="員工管理 - 地中海風" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AppendEmp.aspx.cs" Inherits="Midterm01.AppendEmp" %>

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

    .med-container {
        font-family: "Microsoft JhengHei", Arial, sans-serif;
        padding: 30px 15px;
    }

    .med-card {
        background: var(--white);
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        border-top: 8px solid var(--med-blue);
        margin: 0 auto;
        max-width: 900px;
    }

    /* 標題與裝飾 */
    .med-title-section {
        text-align: center;
        margin-bottom: 40px;
    }

    .med-title-section h2 {
        color: var(--med-blue);
        font-weight: bold;
        letter-spacing: 1px;
    }

    /* 表單元件 */
    .form-label {
        font-weight: bold;
        color: var(--text-dark);
        margin-bottom: 8px;
        display: block;
    }

    .form-control, .form-select {
        border-radius: 6px;
        border: 1px solid #ced4da;
        padding: 10px;
        transition: all 0.2s;
    }

    .form-control:focus, .form-select:focus {
        border-color: var(--med-blue);
        box-shadow: 0 0 0 3px rgba(0, 119, 190, 0.1);
        outline: none;
    }

    /* 按鈕樣式 */
    .btn-med-primary {
        background: var(--med-blue);
        color: white !important;
        border: none;
        padding: 10px 25px;
        border-radius: 25px;
        text-decoration: none;
        display: inline-block;
        font-weight: bold;
        transition: all 0.3s;
    }

    .btn-med-primary:hover {
        background: #005a91;
        box-shadow: 0 4px 12px rgba(0, 119, 190, 0.3);
        transform: translateY(-1px);
    }

    .btn-med-outline {
        background: transparent;
        color: var(--med-blue) !important;
        border: 2px solid var(--med-blue);
        padding: 8px 25px;
        border-radius: 25px;
        text-decoration: none;
        display: inline-block;
        font-weight: bold;
        transition: all 0.3s;
    }

    .btn-med-outline:hover {
        background: var(--light-blue);
        text-decoration: none;
    }

    /* 檢視模式專用 */
    .avatar-circle {
        width: 80px;
        height: 80px;
        background: var(--light-blue);
        color: var(--med-blue);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto;
        border: 3px solid var(--med-blue);
    }

    .info-box {
        background: #fcfcfc;
        padding: 15px;
        border-radius: 8px;
        border-left: 4px solid var(--light-blue);
        height: 100%;
    }

    .info-label {
        display: block;
        font-size: 0.85rem;
        color: #7f8c8d;
        margin-bottom: 5px;
    }

    .info-value {
        font-weight: 600;
        color: var(--text-dark);
    }

    .badge-extension {
        background: #e9ecef;
        padding: 2px 8px;
        border-radius: 4px;
        font-size: 0.8rem;
    }

    /* 分頁樣式 */
    .formview-pager table {
        margin: 20px auto 0;
    }

    .formview-pager td {
        padding: 0 5px;
    }

    .formview-pager a, .formview-pager span {
        display: block;
        width: 30px;
        height: 30px;
        line-height: 30px;
        text-align: center;
        border-radius: 50%;
        text-decoration: none;
    }

    .formview-pager a {
        background: var(--light-blue);
        color: var(--med-blue);
    }

    .formview-pager span {
        background: var(--med-blue);
        color: white;
    }
</style>

<div class="med-container">
    <div class="med-card">
        <div class="med-title-section">
            <h2>員工資料管理系統</h2>
            
        </div>

        <asp:FormView ID="FormView1" runat="server" DataKeyNames="EmployeeID" DataSourceID="SqlDataSource1" OnPageIndexChanging="FormView1_PageIndexChanging" DefaultMode="Insert" Width="100%">
            
            <EditItemTemplate>
                <div class="row g-4">
                    <div class="col-md-12 mb-3">
                        <div class="d-flex align-items-center gap-2">
                            <span style="background: var(--med-blue); color: white; padding: 5px 15px; border-radius: 20px; font-size: 0.9rem;">編輯員工模式</span>
                            <span class="text-muted small">系統編號: <asp:Label ID="EmployeeIDLabel1" runat="server" Text='<%# Eval("EmployeeID") %>' /></span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">姓氏</label>
                        <asp:TextBox ID="LastNameTextBox" runat="server" CssClass="form-control" Text='<%# Bind("LastName") %>' />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">名字</label>
                        <asp:TextBox ID="FirstNameTextBox" runat="server" CssClass="form-control" Text='<%# Bind("FirstName") %>' />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">職稱頭銜</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select" DataSourceID="SqlDataSource3" DataTextField="Title" DataValueField="Title" SelectedValue='<%# Bind("Title") %>'></asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">尊稱</label>
                        <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-select" DataSourceID="SqlDataSource2" DataTextField="TitleOfCourtesy" DataValueField="TitleOfCourtesy" SelectedValue='<%# Bind("TitleOfCourtesy") %>'></asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">出生日期</label>
                        <asp:TextBox ID="BirthDateTextBox" runat="server" CssClass="form-control" Text='<%# Bind("BirthDate") %>' placeholder="YYYY/MM/DD" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">雇用日期</label>
                        <asp:TextBox ID="HireDateTextBox" runat="server" CssClass="form-control" Text='<%# Bind("HireDate") %>' placeholder="YYYY/MM/DD" />
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">詳細住址</label>
                        <asp:TextBox ID="AddressTextBox" runat="server" CssClass="form-control" Text='<%# Bind("Address") %>' />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">城市</label>
                        <asp:TextBox ID="CityTextBox" runat="server" CssClass="form-control" Text='<%# Bind("City") %>' />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">地區</label>
                        <asp:TextBox ID="RegionTextBox" runat="server" CssClass="form-control" Text='<%# Bind("Region") %>' />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">郵遞區號</label>
                        <asp:TextBox ID="PostalCodeTextBox" runat="server" CssClass="form-control" Text='<%# Bind("PostalCode") %>' />
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">報告對象 (主管)</label>
                        <asp:DropDownList ID="DropDownList4" runat="server" CssClass="form-select" AppendDataBoundItems="true" DataSourceID="SqlDataSource4" DataTextField="FullName" DataValueField="EmployeeID" SelectedValue='<%# Bind("ReportsTo") %>'>
                            <asp:ListItem Value="">-- 請選擇直屬主管 --</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">個人備註</label>
                        <asp:TextBox ID="NotesTextBox" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" Text='<%# Bind("Notes") %>' />
                    </div>
                </div>
                <div class="mt-5 text-center">
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" CssClass="btn-med-primary" Text="儲存所有變更" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" CssClass="btn-med-outline ms-3" Text="取消並返回" />
                </div>
            </EditItemTemplate>

            <InsertItemTemplate>
                <div class="row g-4">
                    <div class="col-md-6">
                        <label class="form-label">姓氏 (LastName)</label>
                        <asp:TextBox ID="LastNameTextBox" runat="server" CssClass="form-control" Text='<%# Bind("LastName") %>' />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">名字 (FirstName)</label>
                        <asp:TextBox ID="FirstNameTextBox" runat="server" CssClass="form-control" Text='<%# Bind("FirstName") %>' />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">頭銜 (Title)</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select" DataSourceID="SqlDataSource3" DataTextField="Title" DataValueField="Title" SelectedValue='<%# Bind("Title") %>'></asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">尊稱 (Courtesy)</label>
                        <asp:DropDownList ID="DropDownList3" runat="server" CssClass="form-select" DataSourceID="SqlDataSource2" DataTextField="TitleOfCourtesy" DataValueField="TitleOfCourtesy" SelectedValue='<%# Bind("TitleOfCourtesy") %>'></asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">出生日期</label>
                        <asp:TextBox ID="BirthDateTextBox" runat="server" CssClass="form-control" Text='<%# Bind("BirthDate") %>' placeholder="YYYY-MM-DD" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">雇用日期</label>
                        <asp:TextBox ID="HireDateTextBox" runat="server" CssClass="form-control" Text='<%# Bind("HireDate") %>' placeholder="YYYY-MM-DD" />
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">通訊地址</label>
                        <asp:TextBox ID="AddressTextBox" runat="server" CssClass="form-control" Text='<%# Bind("Address") %>' />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">城市</label>
                        <asp:TextBox ID="CityTextBox" runat="server" CssClass="form-control" Text='<%# Bind("City") %>' />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">國家</label>
                        <asp:TextBox ID="CountryTextBox" runat="server" CssClass="form-control" Text='<%# Bind("Country") %>' />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">郵遞區號</label>
                        <asp:TextBox ID="PostalCodeTextBox" runat="server" CssClass="form-control" Text='<%# Bind("PostalCode") %>' />
                    </div>
                </div>
                <div class="mt-5 text-center">
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" CssClass="btn-med-primary" Text="建立新員工檔案" />
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" CssClass="btn-med-outline ms-3" Text="返回列表" />
                </div>
            </InsertItemTemplate>

            <ItemTemplate>
                <div class="row g-4">
                    <div class="col-12 text-center mb-4">
                        <div class="avatar-circle">
                            <i class="glyphicon glyphicon-user" style="font-size: 30px;"></i>
                        </div>
                        <h2 class="mt-3" style="color: var(--med-blue);">
                            <asp:Label ID="TitleOfCourtesyLabel" runat="server" Text='<%# Bind("TitleOfCourtesy") %>' /> 
                            <asp:Label ID="FirstNameLabel" runat="server" Text='<%# Bind("FirstName") %>' /> 
                            <asp:Label ID="LastNameLabel" runat="server" Text='<%# Bind("LastName") %>' />
                        </h2>
                        <span style="background: var(--light-blue); color: var(--med-blue); padding: 5px 15px; border-radius: 20px; font-weight: bold;">
                             <asp:Label ID="TitleLabel" runat="server" Text='<%# Bind("Title") %>' />
                        </span>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="info-box">
                            <span class="info-label">員工編號</span>
                            <span class="info-value"><asp:Label ID="EmployeeIDLabel" runat="server" Text='<%# Eval("EmployeeID") %>' /></span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="info-box">
                            <span class="info-label">出生日期</span>
                            <span class="info-value"><asp:Label ID="BirthDateLabel" runat="server" Text='<%# Bind("BirthDate") %>' /></span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="info-box">
                            <span class="info-label">雇用日期</span>
                            <span class="info-value"><asp:Label ID="HireDateLabel" runat="server" Text='<%# Bind("HireDate") %>' /></span>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="info-box">
                            <span class="info-label">聯絡電話</span>
                            <span class="info-value">
                                <asp:Label ID="HomePhoneLabel" runat="server" Text='<%# Bind("HomePhone") %>' /> 
                                <span class="badge-extension ms-2">分機 <asp:Label ID="ExtensionLabel" runat="server" Text='<%# Bind("Extension") %>' /></span>
                            </span>
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="info-box">
                            <span class="info-label">通訊地址</span>
                            <span class="info-value">
                                <asp:Label ID="AddressLabel" runat="server" Text='<%# Bind("Address") %>' />, 
                                <asp:Label ID="CityLabel" runat="server" Text='<%# Bind("City") %>' /> 
                                <asp:Label ID="RegionLabel" runat="server" Text='<%# Bind("Region") %>' /> 
                                <asp:Label ID="PostalCodeLabel" runat="server" Text='<%# Bind("PostalCode") %>' />, 
                                <asp:Label ID="CountryLabel" runat="server" Text='<%# Bind("Country") %>' />
                            </span>
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="info-box">
                            <span class="info-label">備註資訊</span>
                            <div class="info-value text-muted" style="font-style: italic;">
                                <asp:Label ID="NotesLabel" runat="server" Text='<%# Bind("Notes") %>' />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="mt-5 pt-4 border-top text-center d-flex justify-content-center gap-3">
                    <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" CssClass="btn-med-primary" Text="編輯員工" />
                    <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" CssClass="btn-med-outline" Text="刪除員工" OnClientClick="return confirm('確定要永久刪除此位員工的資料嗎？')" />
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" CssClass="btn-med-outline" Text="新增員工" />
                </div>
            </ItemTemplate>

            <PagerStyle HorizontalAlign="Center" CssClass="formview-pager" />

        </asp:FormView>
    </div>
</div>

<!-- 資料來源 -->
<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>"
    DeleteCommand="DELETE FROM [Employees] WHERE [EmployeeID] = @EmployeeID"
    InsertCommand="INSERT INTO [Employees] ([LastName], [FirstName], [Title], [TitleOfCourtesy], [BirthDate], [HireDate], [Address], [City], [Region], [PostalCode], [Country], [HomePhone], [Extension], [Notes], [ReportsTo]) VALUES (@LastName, @FirstName, @Title, @TitleOfCourtesy, @BirthDate, @HireDate, @Address, @City, @Region, @PostalCode, @Country, @HomePhone, @Extension, @Notes, @ReportsTo)"
    SelectCommand="SELECT [EmployeeID], [LastName], [FirstName], [Title], [TitleOfCourtesy], CONVERT(VARCHAR(10),BirthDate,111) as BirthDate, CONVERT(VARCHAR(10),HireDate,111) as HireDate, [Address], [City], [Region], [PostalCode], [Country], [HomePhone], [Extension], [Notes], [ReportsTo] FROM [Employees]"
    UpdateCommand="UPDATE [Employees] SET [LastName] = @LastName, [FirstName] = @FirstName, [Title] = @Title, [TitleOfCourtesy] = @TitleOfCourtesy, [BirthDate] = @BirthDate, [HireDate] = @HireDate, [Address] = @Address, [City] = @City, [Region] = @Region, [PostalCode] = @PostalCode, [Country] = @Country, [HomePhone] = @HomePhone, [Extension] = @Extension, [Notes] = @Notes, [ReportsTo] = @ReportsTo WHERE [EmployeeID] = @EmployeeID">
    <DeleteParameters>
        <asp:Parameter Name="EmployeeID" Type="Int32" />
    </DeleteParameters>
    <InsertParameters>
        <asp:Parameter Name="LastName" Type="String" />
        <asp:Parameter Name="FirstName" Type="String" />
        <asp:Parameter Name="Title" Type="String" />
        <asp:Parameter Name="TitleOfCourtesy" Type="String" />
        <asp:Parameter Name="BirthDate" Type="DateTime" />
        <asp:Parameter Name="HireDate" Type="DateTime" />
        <asp:Parameter Name="Address" Type="String" />
        <asp:Parameter Name="City" Type="String" />
        <asp:Parameter Name="Region" Type="String" />
        <asp:Parameter Name="PostalCode" Type="String" />
        <asp:Parameter Name="Country" Type="String" />
        <asp:Parameter Name="HomePhone" Type="String" />
        <asp:Parameter Name="Extension" Type="String" />
        <asp:Parameter Name="Notes" Type="String" />
        <asp:Parameter Name="ReportsTo" Type="Int32" />
    </InsertParameters>
    <UpdateParameters>
        <asp:Parameter Name="LastName" Type="String" />
        <asp:Parameter Name="FirstName" Type="String" />
        <asp:Parameter Name="Title" Type="String" />
        <asp:Parameter Name="TitleOfCourtesy" Type="String" />
        <asp:Parameter Name="BirthDate" Type="DateTime" />
        <asp:Parameter Name="HireDate" Type="DateTime" />
        <asp:Parameter Name="Address" Type="String" />
        <asp:Parameter Name="City" Type="String" />
        <asp:Parameter Name="Region" Type="String" />
        <asp:Parameter Name="PostalCode" Type="String" />
        <asp:Parameter Name="Country" Type="String" />
        <asp:Parameter Name="HomePhone" Type="String" />
        <asp:Parameter Name="Extension" Type="String" />
        <asp:Parameter Name="Notes" Type="String" />
        <asp:Parameter Name="ReportsTo" Type="Int32" />
        <asp:Parameter Name="EmployeeID" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>

<asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand=" select TitleOfCourtesy from dbo.Employees group by TitleOfCourtesy"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand=" select Title from dbo.Employees group by Title"></asp:SqlDataSource>
<asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:NorthwindConnectionString %>" SelectCommand="SELECT [EmployeeID], ([LastName]+' '+[FirstName]) AS FullName FROM [Employees]"></asp:SqlDataSource>

</asp:Content>