<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="LearnFinityCircle.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tutor Maintenance</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color:#f5f7fa; color:#333; line-height:1.6; padding:20px; }

        .container { max-width:1200px; margin:0 auto; }
        header { background: linear-gradient(135deg, #1a4e8a, #2c6db3); color:white; padding:20px; border-radius:8px; margin-bottom:25px; text-align:center; box-shadow:0 4px 6px rgba(0,0,0,0.1); }
        h1 { font-size:28px; margin-bottom:5px; }
        .subtitle { font-size:16px; opacity:0.9; }

        .form-sections { display:flex; gap:20px; flex-wrap:wrap; margin-bottom:30px; }
        .form-section { flex:1; min-width:300px; background:white; border-radius:8px; padding:20px; box-shadow:0 4px 6px rgba(0,0,0,0.1); }
        .data-section { background:white; border-radius:8px; padding:20px; box-shadow:0 4px 6px rgba(0,0,0,0.1); margin-bottom:20px; }

        .section-title { color:#1a4e8a; border-bottom:2px solid #1a4e8a; padding-bottom:10px; margin-bottom:20px; font-size:20px; }
        .form-group { margin-bottom:15px; }
        label { display:block; margin-bottom:5px; font-weight:600; color:#1a4e8a; }
        .required::after { content:" *"; color:#e63946; }

        input, select { width:100%; padding:10px; border:1px solid #ddd; border-radius:4px; font-size:16px; }
        input:focus, select:focus { outline:none; border-color:#1a4e8a; box-shadow:0 0 0 2px rgba(26,78,138,0.2); }

        button, .btn { background:#1a4e8a; color:white; border:none; padding:12px 20px; border-radius:4px; cursor:pointer; font-size:16px; font-weight:600; margin-top:10px; transition:background 0.3s; }
        button:hover, .btn:hover { background:#153e6d; }

        .btn-warning { background:#ffc107; color:#333; }
        .btn-warning:hover { background:#e0a800; }

        .btn-secondary { background:#6c757d; color:white; }
        .btn-secondary:hover { background:#5a6268; }

        .message-panel { padding:15px; border-radius:4px; margin-bottom:20px; }
        .success { background-color:#d4edda; color:#155724; border:1px solid #c3e6cb; }
        .error { background-color:#f8d7da; color:#721c24; border:1px solid #f5c6cb; }

        table { width:100%; border-collapse:collapse; margin-top:15px; }
        th, td { padding:12px 15px; text-align:left; border-bottom:1px solid #ddd; }
        th { background-color:#1a4e8a; color:white; }
        tr:nth-child(even) { background-color:#f8f9fa; }
        tr:hover { background-color:#e9ecef; }

        .home-btn { display:block; text-align:center; background:#28a745; color:white; text-decoration:none; padding:12px; border-radius:4px; margin-top:20px; font-weight:600; transition:background 0.3s; }
        .home-btn:hover { background:#218838; }

        .record-count { display:block; margin-bottom:10px; font-weight:600; color:#1a4e8a; }

        @media (max-width:768px) { .form-sections { flex-direction:column; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- HEADER -->
            <header>
                <h1>Tutor Maintenance</h1>
                <p class="subtitle">Manage tutor records with ease</p>
            </header>

            <!-- MESSAGE PANEL -->
            <asp:Panel ID="pnlMessage" runat="server" CssClass="message-panel" Visible="false">
                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
            </asp:Panel>

            <div class="form-sections">
                <!-- ADD/UPDATE FORM SECTION -->
                <div class="form-section">
                    <div class="section-title">Tutor Details</div>
                    <div class="form-group">
                        <label class="required">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label class="required">First Name</label>
                        <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label class="required">Last Name</label>
                        <asp:TextBox ID="txtLastName" runat="server"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label class="required">Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label class="required">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                    </div>
<div class="form-group">
    <label class="required">Subject</label>
    <asp:DropDownList ID="ddlSubject" runat="server">
        <asp:ListItem Text="-- Select Subject --" Value=""></asp:ListItem>
        <asp:ListItem Text="Business Studies" Value="Business Studies"></asp:ListItem>
        <asp:ListItem Text="Accounting" Value="Accounting"></asp:ListItem>
        <asp:ListItem Text="Mathematics" Value="Mathematics"></asp:ListItem>
        <asp:ListItem Text="Life Science" Value="Life Science"></asp:ListItem>
        <asp:ListItem Text="Physical Science" Value="Physical Science"></asp:ListItem>
    </asp:DropDownList>

                    <div class="button-group">
                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn" OnClick="btnSave_Click" />
                        <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-warning" OnClick="btnUpdate_Click" Enabled="false" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" />
                        <asp:Button ID="btnHome" runat="server" Text="Home" CssClass="btn btn-secondary" OnClick="btnHome_Click" />
                    </div>
                </div>

                <!-- DATA GRID SECTION -->
                <div class="data-section">
                    <div class="section-title">Tutor Records</div>

                    <!-- RECORD COUNT -->
                    <asp:Label ID="lblRecordCount" runat="server" CssClass="record-count"></asp:Label>

                    <!-- GRID VIEW -->
                    <asp:GridView ID="GridViewTutors" runat="server" AutoGenerateColumns="False" CssClass="table"
                        AllowPaging="True" PageSize="5"
                        DataKeyNames="Username"
                        OnPageIndexChanging="GridViewTutors_PageIndexChanging"
                        OnSelectedIndexChanged="GridViewTutors_SelectedIndexChanged">
                        <Columns>
                            <asp:BoundField DataField="Username" HeaderText="Username" />
                            <asp:BoundField DataField="First_Name" HeaderText="First Name" />
                            <asp:BoundField DataField="Last_Name" HeaderText="Last Name" />
                            <asp:BoundField DataField="Phone_No" HeaderText="Phone" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="Subject" HeaderText="Subject" />
                            <asp:CommandField ShowSelectButton="True" SelectText="Select" />
                        </Columns>
                    </asp:GridView>

                    <a href="Default.aspx" class="home-btn">Go to Home Page</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

