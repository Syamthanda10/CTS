<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudyMaterial.aspx.cs" Inherits="LearnFinityCircle.StudyMaterial" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Study Materials - LearnFinity Circle</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #333;
        }

        .page-container {
            min-height: 100%;
            display: flex;
            flex-direction: column;
        }

        /* HEADER */
        header {
            background: #004080;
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

        /* SUBJECT BUTTONS */
        h2 {
            text-align: center;
            color: #004080;
            margin-top: 20px;
        }

        .subject-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            max-width: 900px;
            margin: 20px auto;
        }

        .subject-card {
            display: block;
            text-align: center;
            background-color: #004080;
            color: white;
            padding: 15px;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            border: none;
        }

        .subject-card:hover {
            background-color: #3366cc;
            transform: translateY(-3px);
        }

        /* MATERIALS LIST */
        .materials-list {
            max-width: 900px;
            margin: 20px auto 50px auto;
            padding: 15px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        .material {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            font-size: 16px;
        }

        .material:last-child {
            border-bottom: none;
        }

        .download {
            color: #004080;
            font-weight: 600;
            text-decoration: none;
        }

        .download:hover {
            text-decoration: underline;
        }

        .no-materials {
            text-align: center;
            color: #555;
            font-size: 16px;
            padding: 20px;
        }

        /* FOOTER */
        footer {
            background: #004080;
            color: white;
            text-align: center;
            padding: 1rem 0;
            margin-top: auto;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">

             <!-- HEADER -->
  <header>
      <img src="LearnFinityLogo.jpg" alt="Logo" />
      <h1>Learnfinity</h1>
  </header>

 

            <!-- BACK TO DASHBOARD BUTTON -->
            <div class="dashboard-btn-container">
                <asp:Button ID="btnBackToDashboard" runat="server" Text="Back to Dashboard" CssClass="dashboard-btn" OnClick="btnBackToDashboard_Click" />
            </div>

            <!-- SUBJECT SELECTION -->
            <h2>Select a Subject</h2>
            <div class="subject-container">
                <asp:Button ID="btnAll" runat="server" Text="All" CommandName="Filter" CommandArgument="" CssClass="subject-card" OnCommand="FilterMaterials" />
                <asp:Button ID="btnBusinessStudies" runat="server" Text="Business Studies" CommandName="Filter" CommandArgument="Business Studies" CssClass="subject-card" OnCommand="FilterMaterials" />
                <asp:Button ID="btnAccounting" runat="server" Text="Accounting" CommandName="Filter" CommandArgument="Accounting" CssClass="subject-card" OnCommand="FilterMaterials" />
                <asp:Button ID="btnMathematics" runat="server" Text="Mathematics" CommandName="Filter" CommandArgument="Mathematics" CssClass="subject-card" OnCommand="FilterMaterials" />
                <asp:Button ID="btnLifeScience" runat="server" Text="Life Science" CommandName="Filter" CommandArgument="Life Science" CssClass="subject-card" OnCommand="FilterMaterials" />
                <asp:Button ID="btnPhysicalScience" runat="server" Text="Physical Science" CommandName="Filter" CommandArgument="Physical Science" CssClass="subject-card" OnCommand="FilterMaterials" />
            </div>

            <!-- MATERIALS LIST -->
            <asp:Panel ID="pnlMaterials" runat="server" CssClass="materials-list" Visible="false">
                <asp:Repeater ID="rptMaterials" runat="server" OnItemCommand="rptMaterials_ItemCommand">
                    <ItemTemplate>
                        <div class="material">
                            <i class="fas fa-file"></i> 
                            <strong><%# Eval("Title") %></strong> 
                            (<%# Eval("Subject") %>) - 
                            <asp:LinkButton ID="btnDownload" runat="server" CommandName="Download" CommandArgument='<%# Eval("Material_ID") %>' CssClass="download">
                                <i class="fas fa-download"></i> Download
                            </asp:LinkButton>
                            <div style="font-size:12px; color:#666;">
                                Uploaded on <%# Eval("Uploaded_Date", "{0:MMM dd, yyyy}") %>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </asp:Panel>

            <!-- NO MATERIALS MESSAGE -->
            <asp:Label ID="lblNoMaterials" runat="server" CssClass="no-materials" Text="No study materials uploaded yet." Visible="false"></asp:Label>

            <!-- FOOTER -->
            <footer>
                <p>&copy; 2025 LearnFinity Circle. All Rights Reserved.</p>
            </footer>
        </div>
    </form>
</body>
</html>
