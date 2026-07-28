<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentMaintenanceForm.aspx.cs" Inherits="LearnFinityCircle.StudentMaintenanceForm" %> 

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Maintenance System</title>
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
    justify-content: flex-end; /* aligns button to the right */
    margin-top: 0;             /* ensures it’s just below the header */
    padding: 1rem 2rem;        /* space around the button */
}

.dashboard-btn {
    background-color: #004080;
    color: white;
    border: none;
    padding: 0.5rem 1rem;     /* smaller padding */
    font-size: 0.9rem;        /* smaller font */
    border-radius: 25px;      /* oval shape */
    cursor: pointer;
    transition: 0.3s;
    width: 149px;           /* set shorter width */
    text-align: center;       /* center text */
}

.dashboard-btn:hover {
    background-color: #3366cc;
}


        h2 {
            color: #004080;
            margin-bottom: 1rem;
        }



        /* FORM & DATA SECTIONS (from your existing StudentMaintenanceForm) */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            flex: 1;
        }

        .form-sections {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .form-section {
            flex: 1;
            min-width: 300px;
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .data-section {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .section-title {
            color: #1a4e8a;
            border-bottom: 2px solid #1a4e8a;
            padding-bottom: 10px;
            margin-bottom: 20px;
            font-size: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #1a4e8a;
        }

        .required::after {
            content: " *";
            color: #e63946;
        }

        input,
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }

        input:focus,
        select:focus {
            outline: none;
            border-color: #1a4e8a;
            box-shadow: 0 0 0 2px rgba(26, 78, 138, 0.2);
        }

        button, .btn-delete, .dashboard-btn {
            font-weight: 600;
        }

        /* FOOTER */
        footer {
            background: #004080;
            color: white;
            text-align: center;
            padding: 1rem 0;
            margin-top: auto;
        }

        /* GridView Styling */
#gvStudents {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    font-size: 15px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    border-radius: 6px;
    overflow: hidden; /* ensures border-radius applies */
}

#gvStudents th {
    background-color: #1a4e8a;
    color: white;
    text-align: left;
    padding: 12px 15px;
    font-weight: 600;
}

#gvStudents td {
    padding: 12px 15px;
    border-bottom: 1px solid #ddd;
    color: #333;
}

#gvStudents tr:nth-child(even) {
    background-color: #f8f9fa;
}

#gvStudents tr:hover {
    background-color: #e9ecef;
    transition: background 0.3s ease;
}

/* Optional: highlight first column (ID) */
#gvStudents td:first-child {
    font-weight: bold;
    color: #1a4e8a;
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
            <div class="container">
                <h2>Student Maintenance Page</h2>

                <asp:Panel ID="pnlMessage" runat="server" CssClass="message-panel" Visible="false">
                    <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                </asp:Panel> 

                <div class="form-sections">
                <!-- ADD STUDENT SECTION -->
                <div class="form-section">
                    <h3>Add New Student</h3>
                    <div>
                        <label for="txtFNameS">First Name</label>
                        <asp:TextBox ID="txtFNameS" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                            ControlToValidate="txtFNameS" ErrorMessage="First name is required"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revFirstName" runat="server" 
                            ControlToValidate="txtFNameS" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only letters allowed"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtLNameS">Last Name</label>
                        <asp:TextBox ID="txtLNameS" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                            ControlToValidate="txtLNameS" ErrorMessage="Last name is required"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revLastName" runat="server" 
                            ControlToValidate="txtLNameS" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only letters allowed"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtPhoneNoS">Phone Number</label>
                        <asp:TextBox ID="txtPhoneNoS" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                            ControlToValidate="txtPhoneNoS" ValidationExpression="^\d{10}$"
                            ErrorMessage="Phone number must be 10 digits"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtEmailS">Email</label>
                        <asp:TextBox ID="txtEmailS" runat="server" TextMode="Email"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                            ControlToValidate="txtEmailS"
                            ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                            ErrorMessage="Invalid email format"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtUserNameS">Username</label>
                        <asp:TextBox ID="txtUserNameS" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                            ControlToValidate="txtUserNameS" ErrorMessage="Username is required"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RequiredFieldValidator>
                    </div>

                    <div>
                        <label for="txtGPhoneNo">Guardian Phone</label>
                        <asp:TextBox ID="txtGPhoneNo" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revGuardianPhone" runat="server" 
                            ControlToValidate="txtGPhoneNo" ValidationExpression="^\d{10}$"
                            ErrorMessage="Guardian phone must be 10 digits"
                            Display="Dynamic" ValidationGroup="AddGroup"></asp:RegularExpressionValidator>
                    </div>

                    <asp:Button ID="btnAdd" runat="server" Text="Add Student"
                        OnClick="btnAdd_Click" ValidationGroup="AddGroup" />
                </div>

                <!-- UPDATE STUDENT SECTION -->
                <div class="form-section">
                    <h3>Update Student</h3>
                    <div>
                        <label for="ddlStudent_ID">Select Student</label>
                        <asp:DropDownList ID="ddlStudent_ID" runat="server" AutoPostBack="true"
                            OnSelectedIndexChanged="ddlStudent_ID_SelectedIndexChanged"></asp:DropDownList>
                    </div>
                    <div>
                        <label for="txtFNameS1">First Name</label>
                        <asp:TextBox ID="txtFNameS1" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFName1" runat="server" 
                            ControlToValidate="txtFNameS1" ErrorMessage="First name required"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revFName1" runat="server" 
                            ControlToValidate="txtFNameS1" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only letters allowed"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtLNameS1">Last Name</label>
                        <asp:TextBox ID="txtLNameS1" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLName1" runat="server" 
                            ControlToValidate="txtLNameS1" ErrorMessage="Last name required"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revLName1" runat="server" 
                            ControlToValidate="txtLNameS1" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only letters allowed"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtPhoneNoS1">Phone Number</label>
                        <asp:TextBox ID="txtPhoneNoS1" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revPhone1" runat="server" 
                            ControlToValidate="txtPhoneNoS1" ValidationExpression="^\d{10}$"
                            ErrorMessage="Phone must be 10 digits"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtEmailS1">Email</label>
                        <asp:TextBox ID="txtEmailS1" runat="server" TextMode="Email"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revEmail1" runat="server" 
                            ControlToValidate="txtEmailS1"
                            ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                            ErrorMessage="Invalid email"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RegularExpressionValidator>
                    </div>

                    <div>
                        <label for="txtUsernameS1">Username</label>
                        <asp:TextBox ID="txtUsernameS1" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUsername1" runat="server" 
                            ControlToValidate="txtUsernameS1" ErrorMessage="Username required"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RequiredFieldValidator>
                    </div>

                    <div>
                        <label for="txtGaurdian1">Guardian Phone</label>
                        <asp:TextBox ID="txtGaurdian1" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revGuardian1" runat="server" 
                            ControlToValidate="txtGaurdian1" ValidationExpression="^\d{10}$"
                            ErrorMessage="Guardian phone must be 10 digits"
                            Display="Dynamic" ValidationGroup="UpdateGroup"></asp:RegularExpressionValidator>
                    </div>

                    <asp:Button ID="btnUpdate" runat="server" Text="Update Student"
                        OnClick="btnUpdate_Click" ValidationGroup="UpdateGroup" />
                </div>

                <!-- DELETE STUDENT SECTION -->
                <div class="form-section">
                    <h3>Delete Student</h3>
                    <div>
                        <label for="ddlStudent_Delete">Select Student</label>
                        <asp:DropDownList ID="ddlStudent_Delete" runat="server"></asp:DropDownList>
                    </div>
                    <div>
                        <label for="txtConfirmDelete">Type 'DELETE' to confirm</label>
                        <asp:TextBox ID="txtConfirmDelete" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDeleteConfirm" runat="server" 
                            ControlToValidate="txtConfirmDelete" ErrorMessage="Confirmation required"
                            Display="Dynamic" ValidationGroup="DeleteGroup"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnDelete" runat="server" Text="Delete Student"
                        OnClick="btnDelete_Click" ValidationGroup="DeleteGroup" />
                </div>
            </div>

            <!-- STUDENT GRID -->
            <div class="data-section">
                <h3>Student Records</h3>
                <asp:GridView ID="gvStudents" runat="server" AutoGenerateColumns="False"
                    OnRowDataBound="gvStudents_RowDataBound" DataKeyNames="Student_ID">
                    <Columns>
                        <asp:BoundField DataField="Student_ID" HeaderText="ID" />
                        <asp:BoundField DataField="First_Name" HeaderText="First Name" />
                        <asp:BoundField DataField="Last_Name" HeaderText="Last Name" />
                        <asp:BoundField DataField="Phone_No" HeaderText="Phone" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="Username" HeaderText="Username" />
                        <asp:BoundField DataField="Gurdian_PhoneNo" HeaderText="Guardian Phone" />
                    </Columns>
                </asp:GridView>
            </div>

                <!-- Your add/update/delete student form sections go here (unchanged) -->
                <!-- ... existing form and GridView content ... -->

            </div>

            <!-- FOOTER -->
            <footer>
                <p>&copy; 2025 Community Tutoring System. All Rights Reserved.</p>
            </footer>
        </div>
    </form>
</body>
</html>

