<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HelpFAQContact.aspx.cs" Inherits="LearnFinityCircle.HelpFAQContact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>FAQ & Contact - Community Tutoring System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;
            color: #333;
        }

        .page-container {
            min-height: 100%;
            display: flex;
            flex-direction: column;
        }

       /* HEADER */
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

        /* BUTTON BELOW HEADER */
        .dashboard-btn-container {
            display: flex;
            justify-content: flex-end;
            padding: 1rem 2rem 0 2rem; /* top padding to push below header */
        }

        .dashboard-btn {
            background-color: #004080;
            color: white;
            border: none;
            padding: 0.7rem 1.5rem;
            font-size: 1rem;
            border-radius: 25px; /* ovallish */
            cursor: pointer;
            transition: 0.3s;
        }

        .dashboard-btn:hover {
            background-color: #3366cc;
        }

        /* MAIN CONTENT */
        section {
            flex: 1;
            max-width: 900px;
            margin: 2rem auto;
            padding: 1rem;
        }

        h2 {
            color: #004080;
            margin-bottom: 1rem;
        }

        .faq-item {
            margin-bottom: 1.5rem;
        }

        .faq-item h3 {
            margin-bottom: 0.5rem;
            color: #3366cc;
        }

        /* FOOTER */
        footer {
            background: #004080;
            color: white;
            text-align: center;
            padding: 1rem 0;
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

            <!-- BUTTON BELOW HEADER -->
            <div class="dashboard-btn-container">
                <asp:Button ID="btnBackToDashboard" runat="server" Text="Back to Dashboard" CssClass="dashboard-btn" OnClick="btnBackToDashboard_Click" />
            </div>

            <!-- MAIN CONTENT -->
            <section>
                <h2>Frequently Asked Questions</h2>

                <div class="faq-item">
                    <h3>Q: Do I need a login to use the system?</h3>
                    <p>A: No, this platform does not require a login or password. Students can access study materials and book sessions directly.</p>
                </div>

                <div class="faq-item">
                    <h3>Q: How do I book a tutoring session?</h3>
                    <p>A: Use the "Book A Tutoring Session" feature available from the main menu or dashboard.</p>
                </div>

                <div class="faq-item">
                    <h3>Q: How do I access study materials?</h3>
                    <p>A: Navigate to "Access Study Materials" from the main menu to download PDFs and other resources.</p>
                </div>

                <div class="faq-item">
                    <h3>Q: How can I contact support?</h3>
                    <p>A: You can email support@tutoring.com or call +27 123 456 7890.</p>
                </div>
            </section>

            <!-- FOOTER -->
            <footer>
                <p>&copy; 2025 Community Tutoring System. All Rights Reserved.</p>
            </footer>
        </div>
    </form>
</body>
</html>
