<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="LearnFinityCircle.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Community Tutoring System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff; /* White background */
            color: #333;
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

        /* NAVIGATION MENU */
        .menu-container {
            background-color: #004080;
        }

        .menu-wrapper {
            max-width: 1200px;
            margin: auto;
            padding: 0 1rem;
        }

        asp\:Menu {
            width: 100%;
        }

        /* HERO SECTION */
        .hero {
            background: linear-gradient(to right, #004080, #3366cc); /* Blue gradient */
            color: white;
            text-align: center;
            padding: 5rem 1rem;
        }

        .hero h2 {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .hero p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
        }

        .hero button {
            background-color: white;
            color: #004080;
            border: 2px solid #004080;
            padding: 0.8rem 1.5rem;
            font-size: 1rem;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s ease;
            border-radius: 25px;
        }

        .hero button:hover {
            background-color: #004080;
            color: white;
        }

        /* FEATURES SECTION */
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            max-width: 1200px;
            margin: 3rem auto;
            padding: 0 1rem;
        }

        .feature-card {
            background: #ffffff;
            padding: 2rem;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            border-top: 4px solid #004080;
        }

        .feature-card h3 {
            margin-bottom: 1rem;
            color: #004080;
        }

        /* FOOTER */
        footer {
            background: #004080;
            color: white;
            text-align: center;
            padding: 1.5rem;
            margin-top: 3rem;
        }

        footer p {
            margin: 0.3rem 0;
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
            header {
                flex-direction: column;
                text-align: center;
            }

            .hero h2 {
                font-size: 2rem;
            }
        }
        .auto-style1 {
            width: 61px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <header>
            <img src="LearnFinityLogo.jpg" alt="Logo" class="auto-style1" />
            <h1>Learnfinity</h1>
        </header>

        <!-- NAVIGATION MENU -->
        <div class="menu-container">
            <div class="menu-wrapper">
                <asp:Menu ID="Menu1" runat="server" BackColor="#004080" 
                          ForeColor="White" Font-Names="Verdana" Font-Size="Large"
                          Orientation="Horizontal"
                          StaticSubMenuIndent="10px" OnMenuItemClick="Menu1_MenuItemClick">
                    <DynamicHoverStyle BackColor="#3366cc" ForeColor="White" />
                    <DynamicMenuItemStyle HorizontalPadding="10px" VerticalPadding="5px" />
                    <DynamicMenuStyle BackColor="#004080" />
                    <Items>
                        <asp:MenuItem Text="Student" Value="Student">
                            <asp:MenuItem Text="Register / Manage Profile" Value="StudentMaintenanceForm"></asp:MenuItem>
                            <asp:MenuItem Text="Access Study Materials" Value="StudyMaterial"></asp:MenuItem>
                            <asp:MenuItem Text="Book A tutoring Session" Value="BookAppointment"></asp:MenuItem>
                            <asp:MenuItem Text="Check Appointment Status" Value="AppointmentStatus"></asp:MenuItem>
                          
                        </asp:MenuItem>
                        <asp:MenuItem Text="Tutor" Value="Tutor">
                            <asp:MenuItem Text="Register / Manage Profile" Value="Register"></asp:MenuItem>
                            <asp:MenuItem Text="Manage Appointment Requests" Value="AcceptOrDeclineAppointments"></asp:MenuItem>
                            <asp:MenuItem Text="Upload & Manage Study Materials" Value="StudyMaterialMaintenance"></asp:MenuItem>
                              <asp:MenuItem Text="Mark Attendance" Value="Attendence"></asp:MenuItem>
                        </asp:MenuItem>
                        <asp:MenuItem Text="Administration" Value="Administration">
                            <asp:MenuItem Text="Remove Tutor" Value="DeleteTutor"></asp:MenuItem>
                            <asp:MenuItem Text="Generate Reports" Value="RequestReports"></asp:MenuItem>
                        </asp:MenuItem>
                        <asp:MenuItem Text="Help" Value="Help">
                            <asp:MenuItem Text="User Guide" Value="HelpUserGuide"></asp:MenuItem>
                            <asp:MenuItem Text="FAQ & Contact" Value="HelpFAQContact"></asp:MenuItem>

                         </asp:MenuItem>

                    </Items>
                    <StaticHoverStyle BackColor="#3366cc" ForeColor="White" />
                    <StaticMenuItemStyle HorizontalPadding="15px" VerticalPadding="10px" />
                </asp:Menu>
            </div>
        </div>

        <!-- HERO SECTION -->
        <section class="hero">
            <h2>Your goals, your growth, our guidance</h2>
            <p>Book sessions, manage study material, and connect with expert tutors easily.</p>
          
        </section>

        <!-- FEATURES SECTION -->
        <section class="features">
            <div class="feature-card">
                <h3>Easy Material Access</h3>
                <p>Students can easily access and download study materials uploaded by tutors.</p>
            </div>
            <div class="feature-card">
                <h3>Tutor Management</h3>
                <p>Tutors can register, manage appointments, and upload resources with ease.</p>
            </div>
            <div class="feature-card">
                <h3>Simple Booking</h3>
                <p>Book your tutoring appointments quickly with our streamlined system.</p>
            </div>
            <div class="feature-card">
                <h3>Admin Tools</h3>
                <p>Admins have full control over tutors, reports, and system monitoring.</p>
            </div>
        </section>

        <!-- FOOTER -->
        <footer>
            <p>&copy; 2025 Community Tutoring System. All Rights Reserved.</p>
            <p>Email: support@tutoring.com | Phone: +27 123 456 7890</p>
        </footer>
    </form>
</body>
</html>

