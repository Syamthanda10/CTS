<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteTutor.aspx.cs" Inherits="LearnFinityCircle.DeleteTutor" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delete Tutor - LearnFinity Circle</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

        body {
            background-color: #1e56ad;
            color: #fff;
            line-height: 1.6;
            padding: 20px;
        }

        .container { max-width: 1000px; margin: 0 auto; }

        /* Header */
        header {
            background-color: #1550a1;
            color: white;
            padding: 25px 0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            border-radius: 10px;
            margin-bottom: 30px;
        }

        .header-content { display: flex; justify-content: center; align-items: center; }
        .logo { display: flex; align-items: center; }
        .logo i { font-size: 32px; margin-right: 15px; }
        .logo h1 { font-size: 28px; font-weight: 700; }

        /* Page title */
        .page-title { text-align: center; margin-bottom: 30px; }
        .page-title h2 { font-size: 32px; color: #fff; margin-bottom: 10px; }
        .page-title p { color: #e0e0e0; max-width: 700px; margin: 0 auto; }

        /* Form Container */
        .form-container {
            background-color: #fff;
            color: #001f3f;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
            margin-bottom: 30px;
        }

        .form-group { margin-bottom: 25px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #001f3f; font-size: 18px; }

        .form-control, .form-select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #1e56ad;
            border-radius: 6px;
            font-size: 16px;
            transition: all 0.3s ease;
            color: #001f3f;
        }

        .form-control:focus, .form-select:focus {
            outline: none;
            border-color: #1550a1;
            box-shadow: 0 0 0 3px rgba(30,86,173,0.2);
        }

        /* Buttons */
        .btn { padding: 12px 25px; border: none; border-radius: 6px; font-size: 16px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; }
        .btn-danger { background-color: #dc3545; color: #fff; }
        .btn-danger:hover { background-color: #c82333; }
        .btn-secondary { background-color: #e0e0e0; color: #001f3f; }
        .btn-secondary:hover { background-color: #d4d4d4; }
        .btn-home { background-color: #1e56ad; color: #fff; border: 1px solid #1550a1; }
        .btn-home:hover { background-color: #1550a1; }

        .button-group { display: flex; justify-content: center; gap: 15px; margin-top: 30px; flex-wrap: wrap; }

        /* Tutor Details */
        .tutor-details {
            background: #fff;
            color: #001f3f;
            border-radius: 8px;
            padding: 20px;
            margin-top: 20px;
            border-left: 4px solid #1e56ad;
        }
        .tutor-details h4 { color: #1e56ad; margin-bottom: 15px; font-size: 20px; }
        .detail-row { display: flex; margin-bottom: 10px; }
        .detail-label { font-weight: 600; width: 120px; color: #001f3f; }
        .detail-value { flex: 1; color: #001f3f; }

        /* Status Message */
        .status-message { padding: 15px; border-radius: 6px; margin-bottom: 20px; text-align: center; font-weight: 500; }
        .status-success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .status-error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }

        /* Footer */
        footer { text-align: center; margin-top: 40px; color: #e0e0e0; }

        @media (max-width: 768px) {
            .button-group { flex-direction: column; }
            .btn { width: 100%; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Header -->
        <header>
            <div class="container header-content">
                <div class="logo">
                    <i class="fas fa-graduation-cap"></i>
                    <h1>LearnFinity Circle</h1>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="main-content">
            <div class="container">
                <div class="page-title">
                    <h2>Delete Tutor Account</h2>
                    <p>Remove tutor accounts from the system. This action cannot be undone.</p>
                </div>

                <div class="form-container">
                    <!-- Status Message -->
                    <asp:Panel ID="pnlMessage" runat="server" CssClass="status-message" Visible="false">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </asp:Panel>

                    <div class="form-group">
                        <label for="ddlTutors"><i class="fas fa-chalkboard-teacher"></i> Select Tutor to Delete</label>
                        <asp:DropDownList ID="ddlTutors" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlTutors_SelectedIndexChanged">
                            <asp:ListItem Text="-- Select a Tutor --" Value=""></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Tutor Details -->
                    <asp:Panel ID="pnlTutorDetails" runat="server" CssClass="tutor-details" Visible="false">
                        <h4><i class="fas fa-info-circle"></i> Tutor Details</h4>
                        <div class="detail-row">
                            <span class="detail-label">Name:</span>
                            <span class="detail-value"><asp:Literal ID="litName" runat="server"></asp:Literal></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Subject:</span>
                            <span class="detail-value"><asp:Literal ID="litSubject" runat="server"></asp:Literal></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Email:</span>
                            <span class="detail-value"><asp:Literal ID="litEmail" runat="server"></asp:Literal></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-label">Appointments:</span>
                            <span class="detail-value"><asp:Literal ID="litAppointments" runat="server"></asp:Literal></span>
                        </div>
                    </asp:Panel>

                    <div class="button-group">
                        <asp:Button ID="btnDelete" runat="server" Text="Delete Tutor Account" CssClass="btn btn-danger" OnClick="btnDelete_Click" Enabled="false" />
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
                        <asp:Button ID="btnHome" runat="server" Text="Back to Home" CssClass="btn btn-home" OnClick="btnHome_Click" />
                    </div>
                </div>
            </div>
        </main>

        <!-- Footer -->
        <footer>
            <div class="container">
                <p>&copy; 2025 LearnFinity Circle. All rights reserved.</p>
            </div>
        </footer>
    </form>
</body>
</html>
