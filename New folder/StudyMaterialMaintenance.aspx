<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudyMaterialMaintenance.aspx.cs" Inherits="LearnFinityCircle.StudyMaterialMaintenance" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Study Material Maintenance - LearnFinity Circle</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        body { background-color: #1e56ad; color: #001f3f; line-height: 1.6; padding: 20px; }

        .container { max-width: 1200px; margin: 0 auto; }

        header {
    background: #004080; /* Deep blue */
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 1rem 2rem;
}

header img {
    height: 50px;
}

header h1 {
    font-size: 1.8rem;
    margin: 0;
}

        .dashboard-btn-container {
            display: flex;
            justify-content: flex-end;
            padding: 1rem 2rem 0 2rem;
        }

        .dashboard-btn {
            background-color: #004080;
            color: white;
            border: none;
            padding: 0.7rem 1.5rem;
            font-size: 1rem;
            border-radius: 25px;
            cursor: pointer;
            transition: 0.3s;
        }

        .dashboard-btn:hover {
            background-color: #3366cc;
        }
        .header-content { display: flex; justify-content: center; align-items: center; }
        .logo i { font-size: 32px; margin-right: 15px; }
        .logo h1 { font-size: 28px; font-weight: 700; color: #fff; }

        /* Page title */
        .page-title { text-align: center; margin-bottom: 30px; }
        .page-title h2 { font-size: 32px; color: #fff; margin-bottom: 10px; }
        .page-title p { color: #e0e0e0; max-width: 700px; margin: 0 auto; }

        /* Form */
        .form-container {
            background: #fff;
            color: #001f3f;
            border-radius: 10px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #001f3f; }
        .form-control, .form-select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #1e56ad;
            border-radius: 6px;
            font-size: 16px;
            background-color: #fff;
            color: #001f3f;
            transition: 0.3s;
        }
        .form-control:focus, .form-select:focus {
            outline: none;
            border-color: #1e56ad;
            box-shadow: 0 0 0 3px rgba(30,86,173,0.2);
        }

        /* File upload */
        .file-upload {
            border: 2px dashed #1e56ad;
            border-radius: 8px;
            padding: 20px;
            text-align: center;
            background-color: #fff;
            transition: 0.3s;
            color: #001f3f;
        }
        .file-upload:hover { border-color: #001f3f; background-color: #f0f0f0; }
        .file-upload-icon { font-size: 48px; color: #1e56ad; margin-bottom: 15px; }
        .file-input { display: none; }
        .file-label {
            display: inline-block;
            padding: 10px 20px;
            background: #1e56ad;
            color: #fff;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            border: 1px solid #1e56ad;
            transition: 0.3s;
        }
        .file-label:hover { transform: translateY(-2px); box-shadow: 0 4px 8px rgba(30,86,173,0.3); }
        .file-name { margin-top: 10px; font-size: 14px; color: #001f3f; }

        /* Buttons */
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-primary { background: #1e56ad; color: #fff; border: 1px solid #1e56ad; }
        .btn-primary:hover { background: #1550a1; }
        .btn-secondary { background: #1550a1; color: #fff; border: 1px solid #1e56ad; }
        .btn-secondary:hover { background: #1e56ad; }
        .button-group { display: flex; justify-content: center; gap: 15px; margin-top: 20px; }

        /* Materials Grid */
        .materials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px,1fr));
            gap: 20px;
            margin-top: 30px;
        }
        .material-card {
            background: #fff;
            color: #001f3f;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        .material-card:hover { transform: translateY(-5px); }
        .material-icon { font-size: 36px; color: #1e56ad; margin-bottom: 10px; }
        .material-title { font-size: 18px; font-weight: 600; color: #001f3f; }
        .material-details { color: #001f3f; font-size: 14px; margin-top: 10px; }
        .material-actions { display: flex; justify-content: space-between; margin-top: 15px; }
        .btn-download { background: #1e56ad; color: #fff; }
        .btn-download:hover { background: #1550a1; }
        .btn-delete { background: #dc3545; }
        .btn-delete:hover { background: #c82333; }

        /* Status */
        .status-message { padding: 15px; border-radius: 6px; margin-bottom: 20px; text-align: center; color: #001f3f; background: #fff; }

        /* Footer */
        footer { text-align: center; margin-top: 40px; color: #e0e0e0; }

        @media(max-width:768px){
            .button-group { flex-direction: column; }
            .btn { width: 100%; }
            .materials-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
        <!-- Header -->
        <header>
            <div class="container header-content">
                <div class="logo">
                    <i class="fas fa-graduation-cap"></i>
                    <h1>LearnFinity Circle - Study Material Maintenance</h1>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="main-content">
            <div class="container">
                <div class="page-title">
                    <h2>Manage Study Materials</h2>
                    <p>Upload, view, and manage study materials for your students</p>
                </div>

                <div class="form-container">
                    <!-- Status Message -->
                    <asp:Panel ID="pnlMessage" runat="server" CssClass="status-message" Visible="false">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </asp:Panel>

                    <!-- Tutor Selection -->
                    <div class="form-group">
                        <label for="ddlTutors"><i class="fas fa-chalkboard-teacher"></i> Select Tutor</label>
                        <asp:DropDownList ID="ddlTutors" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlTutors_SelectedIndexChanged">
                            <asp:ListItem Text="-- Select a Tutor --" Value=""></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Upload Form -->
                    <asp:Panel ID="pnlUploadForm" runat="server" Visible="false">
                        <div class="form-group">
                            <label for="txtTitle"><i class="fas fa-heading"></i> Material Title</label>
                            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Enter material title"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="ddlSubject"><i class="fas fa-book"></i> Subject</label>
                            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-select">
                                <asp:ListItem Text="-- Select Subject --" Value=""></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label for="ddlType"><i class="fas fa-file-alt"></i> Material Type</label>
                            <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                                <asp:ListItem Text="-- Select Type --" Value=""></asp:ListItem>
                                <asp:ListItem Text="PDF Document" Value="PDF"></asp:ListItem>
                                
                                <asp:ListItem Text="Other" Value="OTHER"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-file-upload"></i> Upload File</label>
                            <div class="file-upload">
                                <div class="file-upload-icon"><i class="fas fa-cloud-upload-alt"></i></div>
                                <p>Click the button below to select a file</p>
                                <asp:FileUpload ID="fileUpload" runat="server" CssClass="file-input" />
                                <label for="fileUpload" class="file-label">Choose File</label>
                                <div class="file-name">
                                    <asp:Label ID="lblFileName" runat="server" Text="No file selected"></asp:Label>
                                </div>
                            </div>
                        </div>

                        <div class="button-group">
                            <asp:Button ID="btnUpload" runat="server" Text="Upload Material" CssClass="btn btn-primary" OnClick="btnUpload_Click" />
                            <asp:Button ID="btnClear" runat="server" Text="Clear Form" CssClass="btn btn-secondary" OnClick="btnClear_Click" />
                            <asp:Button ID="btnHome" runat="server" Text="Back to Home" CssClass="btn btn-secondary" OnClick="btnHome_Click" />
                        </div>
                    </asp:Panel>

                    <!-- Materials Grid -->
                    <asp:Panel ID="pnlMaterials" runat="server" Visible="false">
                        <h3 style="margin: 30px 0 20px; color:#fff;">Existing Study Materials</h3>
                        <div class="materials-grid">
                            <asp:Repeater ID="rptMaterials" runat="server" OnItemCommand="rptMaterials_ItemCommand">
                                <ItemTemplate>
                                    <div class="material-card">
                                        <div class="material-icon"><i class="fas fa-file"></i></div>
                                        <div class="material-title"><%# Eval("Title") %></div>
                                        <div class="material-details">
                                            <p><strong>Subject:</strong> <%# Eval("Subject") %></p>
                                            <p><strong>Type:</strong> <%# Eval("Type") %></p>
                                            <p><strong>Uploaded:</strong> <%# Convert.ToDateTime(Eval("Uploaded_Date")).ToString("MMM dd, yyyy") %></p>
                                        </div>
                                        <div class="material-actions">
                                            <asp:LinkButton ID="btnDownload" runat="server" CommandName="Download" CommandArgument='<%# Eval("Material_ID") %>' CssClass="btn-download"><i class="fas fa-download"></i> Download</asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CommandArgument='<%# Eval("Material_ID") %>' CssClass="btn-delete" OnClientClick="return confirm('Are you sure?');"><i class="fas fa-trash"></i> Delete</asp:LinkButton>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </asp:Panel>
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

    <script>
        document.getElementById("fileUpload").onchange = function () {
            var fileName = this.value.split("\\").pop();
            document.getElementById("lblFileName").textContent = fileName;
        };
    </script>
</body>
</html>
