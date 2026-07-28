<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HelpUserGuide.aspx.cs" Inherits="LearnFinityCircle.HelpUserGuide" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Guide - Community Tutoring System</title>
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

        .guide-step {
            margin-bottom: 1.5rem;
        }

        .guide-step h3 {
            margin-bottom: 0.5rem;
            color: #3366cc;
        }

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

            <!-- BUTTON BELOW HEADER -->
            <div class="dashboard-btn-container">
                <asp:Button ID="btnBackToDashboard" runat="server" Text="Back to Dashboard" CssClass="dashboard-btn" OnClick="btnBackToDashboard_Click" />
            </div>

            <!-- MAIN CONTENT -->
            <section>
                <h2>User Guide</h2>

                <div class="guide-step">
                    <h3>1. Navigating the System</h3>
                    <p>Use the menu at the top to access all major sections: Student, Tutor, Administration, and Help. Click the "Back to Dashboard" button to return to the main dashboard at any time.</p>
                </div>

                <div class="guide-step">
                    <h3>2. Accessing Study Materials</h3>
                    <p>Students can access and download PDF study guides under the "Access Study Materials" menu. Files are organized by subject for easy navigation.</p>
                </div>

                <div class="guide-step">
                    <h3>3. Booking Tutoring Sessions</h3>
                    <p>To book a session, select your subject, preferred tutor, and available time slot. Confirm your booking and check the "Check Appointment Status" section to see if it has been approved.</p>
                </div>

                <div class="guide-step">
                    <h3>4. Managing Appointments (Tutors)</h3>
                    <p>Tutors can view incoming session requests under "Manage Appointment Requests." Accept or decline appointments, and mark attendance for completed sessions.</p>
                </div>

                <div class="guide-step">
                    <h3>5. Uploading and Managing Study Materials (Tutors)</h3>
                    <p>Use the "Upload & Manage Study Materials" section to add new PDFs. Ensure the files are labeled clearly with the subject and topic for student convenience.</p>
                </div>

                <div class="guide-step">
                    <h3>6. Administration</h3>
                    <p>Administrators can remove tutors, generate reports, and monitor overall system activity. This ensures smooth operation and maintains quality standards.</p>
                </div>

                <div class="guide-step">
                    <h3>7. Help & Support</h3>
                    <p>For additional help, use the "FAQ & Contact" section. It provides answers to common questions and contact details for further support.</p>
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

