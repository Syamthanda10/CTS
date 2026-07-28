<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookAppointment.aspx.cs" Inherits="LearnFinityCircle.BookAppointment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Book Appointment - LearnFinityCircle</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;
            color: #333;
        }
        header { background: #004080; color: white; display: flex; align-items: center; justify-content: space-between; padding: 1rem 2rem; }
        header img { height: 50px; }
        header h1 { font-size: 1.8rem; margin: 0; }
        .main-container { display: flex; flex-direction: column; align-items: center; width: 100%; padding: 1rem 2rem; box-sizing: border-box; }
        .form-wrapper { max-width: 800px; width: 100%; }
        .dashboard-btn-container { display: flex; justify-content: center; padding: 1rem 0; }
        .dashboard-btn { background-color: #004080; color: white; border: none; padding: 0.7rem 1.5rem; font-size: 1rem; border-radius: 25px; cursor: pointer; transition: 0.3s; }
        .dashboard-btn:hover { background-color: #3366cc; }
        .form-group { margin-bottom: 1rem; display: flex; flex-direction: column; }
        label { margin-bottom: 0.3rem; font-weight: bold; }
        .validation-error { color: red; font-size: 0.9rem; }
        .selected-info { background-color: #f0f4ff; padding: 1rem; margin-bottom: 1rem; border-radius: 5px; }
        .action-buttons { display: flex; justify-content: center; margin-top: 1rem; margin-bottom: 2rem; }
        .action-buttons .btn { margin-right: 0.5rem; }
        .appointments-grid { width: 100%; border-collapse: collapse; margin-top: 2rem; }
        .appointments-grid th, .appointments-grid td { border: 1px solid #ccc; padding: 0.5rem; text-align: left; }
        .appointments-grid th { background-color: #004080; color: white; }
        .appointments-section { margin-top: 3rem; padding-top: 2rem; border-top: 2px solid #004080; width: 100%; }
        footer { background: #004080; color: white; text-align: center; padding: 1rem 0; margin-top: 2rem; }
        .btn-cancel { background-color: #dc3545; color: white; border: none; padding: 0.3rem 0.8rem; border-radius: 3px; cursor: pointer; }
        .btn-cancel:hover { background-color: #c82333; }
        .btn-cancel:disabled { background-color: #6c757d; cursor: not-allowed; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <header>
            <img src="LearnFinityLogo.jpg" alt="Logo" />
            <h1>Learnfinity</h1>
        </header>

        <div class="main-container">
            <p>Book and manage your tutoring appointments with our expert educators</p>

            <!-- BACK TO DASHBOARD BUTTON -->
            <div class="dashboard-btn-container">
               <asp:Button ID="btnBackToDashboard" runat="server" Text="Back to Dashboard" CssClass="dashboard-btn" OnClick="btnBackToDashboard_Click" CausesValidation="false" />
            </div>

            <div class="form-wrapper">
                <!-- BOOK APPOINTMENT FORM -->
                <h2 style="text-align:center;">Schedule Your Appointment</h2>

                <asp:Panel ID="pnlMessage" runat="server" CssClass="message-panel" Visible="false">
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>
                </asp:Panel>

                <div class="status-display" style="text-align:center;">
                    <strong>Note:</strong> All appointments are initially set to "Pending". Tutor must accept before confirmation.
                </div>

                <!-- STUDENT SELECTION -->
                <div class="form-group">
                    <label for="ddlStudent">Select Your Username</label>
                    <asp:DropDownList ID="ddlStudent" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStudent_SelectedIndexChanged">
                        <asp:ListItem Text="-- Select your username --" Value=""></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvStudent" runat="server" ControlToValidate="ddlStudent"
                        InitialValue="" ErrorMessage="Please select your username" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <asp:Panel ID="pnlStudentInfo" runat="server" Visible="false" CssClass="selected-info">
                    <p><strong>Name:</strong> <asp:Literal ID="litStudentName" runat="server"></asp:Literal></p>
                    <p><strong>Email:</strong> <asp:Literal ID="litStudentEmail" runat="server"></asp:Literal></p>
                </asp:Panel>

                <!-- SUBJECT SELECTION -->
                <div class="form-group">
                    <label for="ddlSubject">Choose Subject</label>
                    <asp:DropDownList ID="ddlSubject" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlSubject_SelectedIndexChanged" Enabled="false">
                        <asp:ListItem Text="-- Select a subject --" Value=""></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="ddlSubject"
                        InitialValue="" ErrorMessage="Please select a subject" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- TUTOR SELECTION -->
                <div class="form-group">
                    <label for="ddlTutor">Select Tutor</label>
                    <asp:DropDownList ID="ddlTutor" runat="server" Enabled="false" AutoPostBack="true" OnSelectedIndexChanged="ddlTutor_SelectedIndexChanged">
                        <asp:ListItem Text="-- Please select a subject first --" Value=""></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvTutor" runat="server" ControlToValidate="ddlTutor"
                        InitialValue="" ErrorMessage="Please select a tutor" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <asp:Panel ID="pnlTutorInfo" runat="server" Visible="false" CssClass="selected-info">
                    <p><strong>Name:</strong> <asp:Literal ID="litTutorName" runat="server"></asp:Literal></p>
                    <p><strong>Subject:</strong> <asp:Literal ID="litTutorSubject" runat="server"></asp:Literal></p>
                </asp:Panel>

                <!-- SESSION NAME -->
                <div class="form-group">
                    <label for="txtSessionName">Session Name</label>
                    <asp:TextBox ID="txtSessionName" runat="server" placeholder="e.g., Algebra Basics"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSessionName" runat="server" ControlToValidate="txtSessionName"
                        ErrorMessage="Session name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- GROUP SIZE -->
                <div class="form-group">
                    <label for="txtGroupSize">Group Size</label>
                    <asp:TextBox ID="txtGroupSize" runat="server" TextMode="Number" min="1" max="10" placeholder="Number of students"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvGroupSize" runat="server" ControlToValidate="txtGroupSize"
                        ErrorMessage="Group size is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvGroupSize" runat="server" ControlToValidate="txtGroupSize" Type="Integer"
                        MinimumValue="1" MaximumValue="10" ErrorMessage="Group size must be between 1 and 10"
                        CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
                </div>

                <!-- APPOINTMENT DATE -->
                <div class="form-group">
                    <label>Select Appointment Date</label>
                    <asp:Calendar ID="calDate" runat="server" OnDayRender="calDate_DayRender" OnSelectionChanged="calDate_SelectionChanged">
                        <TitleStyle BackColor="#0a2463" ForeColor="White" Font-Bold="true" />
                        <SelectedDayStyle BackColor="#1565c0" ForeColor="White" Font-Bold="true" />
                        <TodayDayStyle BackColor="#64b5f6" ForeColor="White" />
                        <OtherMonthDayStyle ForeColor="#cccccc" />
                    </asp:Calendar>
                    <asp:CustomValidator ID="cvDate" runat="server" OnServerValidate="cvDate_ServerValidate"
                        ErrorMessage="Please select a valid date" CssClass="validation-error" Display="Dynamic"></asp:CustomValidator>
                </div>

                <!-- BOOK BUTTON -->
                <div class="action-buttons">
                    <asp:Button ID="btnBook" runat="server" Text="Book Appointment" CssClass="btn btn-primary" OnClick="btnBook_Click" Enabled="false" />
                </div>

                <!-- APPOINTMENTS SECTION -->
                <div class="appointments-section">
                    <h2 style="text-align:center;">Your Appointments</h2>

                    <div class="form-group">
                        <label for="ddlManageStudent">Select Your Username to View Appointments</label>
                        <asp:DropDownList ID="ddlManageStudent" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlManageStudent_SelectedIndexChanged">
                            <asp:ListItem Text="-- Select your username --" Value=""></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvManageStudent" runat="server" ControlToValidate="ddlManageStudent"
                            InitialValue="" ErrorMessage="Please select your username" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <asp:GridView ID="gvAppointments" runat="server" AutoGenerateColumns="False"
                        DataKeyNames="Appointment_ID" CssClass="appointments-grid" Visible="false" 
                        OnRowDataBound="gvAppointments_RowDataBound" OnRowCommand="gvAppointments_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="Appointment_ID" HeaderText="ID" ReadOnly="true" />
                            <asp:BoundField DataField="Session_Name" HeaderText="Session" />
                            <asp:BoundField DataField="Subject" HeaderText="Subject" ReadOnly="true" />
                            <asp:BoundField DataField="Tutor_Name" HeaderText="Tutor" ReadOnly="true" />
                            <asp:BoundField DataField="Appoint_Date" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" ReadOnly="true" />
                            <asp:BoundField DataField="Group_Size" HeaderText="Group Size" ReadOnly="true" />
                            <asp:BoundField DataField="Status" HeaderText="Status" ReadOnly="true" />
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CommandName="CancelAppointment" 
                                        CommandArgument='<%# Container.DataItemIndex %>' CssClass="btn-cancel" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                    <asp:Label ID="lblNoAppointments" runat="server" Text="You have no appointments." Visible="false" CssClass="status-display"></asp:Label>
                </div>
            </div>
        </div>

        <footer>
            <p>&copy; 2025 Community Tutoring System. All Rights Reserved.</p>
        </footer>
    </form>
</body>
</html>