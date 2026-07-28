<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AppointmentStatus.aspx.cs" Inherits="LearnFinityCircle.AppointmentStatus" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Appointment Status</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #0a2463 0%, #1565c0 100%);
            margin: 0;
            padding: 20px;
            color: #333;
            min-height: 100vh;
        }
        
        .container {
            width: 90%;
            max-width: 1000px;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
            position: relative;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #1565c0;
        }
        
        h2 {
            color: #1565c0;
            margin: 0;
        }
        
        .btn-back {
            background: #1565c0;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            transition: background 0.3s;
        }
        
        .btn-back:hover {
            background: #0a2463;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            font-weight: bold;
            color: #1565c0;
            display: block;
            margin-bottom: 8px;
        }
        
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        
        .student-info {
            background: #e8f4ff;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            border-left: 4px solid #1565c0;
        }
        
        .student-info h3 {
            color: #1565c0;
            margin-bottom: 10px;
        }
        
        .student-info p {
            margin: 5px 0;
        }
        
        .appointments-container {
            margin-top: 20px;
        }
        
        .appointments-container h3 {
            color: #1565c0;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        
        .status-message {
            padding: 12px;
            margin: 15px 0;
            border-radius: 4px;
            font-weight: bold;
        }
        
        .status-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .status-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .gridview {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        
        .gridview th {
            background: #1565c0;
            color: white;
            padding: 12px;
            text-align: left;
        }
        
        .gridview td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        
        .gridview tr:nth-child(even) {
            background: #f0f8ff;
        }
        
        .gridview tr:hover {
            background: #e8f4ff;
        }
        
        .status-pending {
            color: #856404;
            background: #fff3cd;
            padding: 5px 10px;
            border-radius: 4px;
            font-weight: bold;
        }
        
        .status-accepted {
            color: #155724;
            background: #d4edda;
            padding: 5px 10px;
            border-radius: 4px;
            font-weight: bold;
        }
        
        .status-rejected {
            color: #721c24;
            background: #f8d7da;
            padding: 5px 10px;
            border-radius: 4px;
            font-weight: bold;
        }
        
        .footer {
            text-align: center;
            margin-top: 30px;
            color: #fff;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Student Appointment Status</h2>
                <asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/Default.aspx" CssClass="btn-back">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </asp:HyperLink>
            </div>
            
            <!-- Status Message -->
            <asp:Panel ID="pnlMessage" runat="server" CssClass="status-message" Visible="false">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>
            
            <!-- Student Selection -->
            <div class="form-group">
                <label for="ddlStudents">Select Student</label>
                <asp:DropDownList ID="ddlStudents" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStudents_SelectedIndexChanged">
                    <asp:ListItem Text="-- Select a Student --" Value=""></asp:ListItem>
                </asp:DropDownList>
            </div>
            
            <!-- Student Information -->
            <asp:Panel ID="pnlStudentInfo" runat="server" CssClass="student-info" Visible="false">
                <h3>Student Information</h3>
                <p><strong>Name:</strong> <asp:Literal ID="litStudentName" runat="server"></asp:Literal></p>
                <p><strong>Email:</strong> <asp:Literal ID="litStudentEmail" runat="server"></asp:Literal></p>
            </asp:Panel>
            
            <!-- Appointments -->
            <asp:Panel ID="pnlAppointments" runat="server" CssClass="appointments-container" Visible="false">
                <h3>Appointment History</h3>
                <asp:GridView ID="gvAppointments" runat="server" CssClass="gridview" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="Session_Name" HeaderText="Session" />
                        <asp:BoundField DataField="Subject" HeaderText="Subject" />
                        <asp:BoundField DataField="Tutor_Name" HeaderText="Tutor" />
                        <asp:BoundField DataField="Group_Size" HeaderText="Group Size" />
                        <asp:BoundField DataField="Appoint_Date" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='status-<%# Eval("Status").ToString().ToLower() %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </asp:Panel>
        </div>
        
        <div class="footer">
            <p>&copy; 2025 LearnFinity Circle. All rights reserved.</p>
        </div>
    </form>
    
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</body>
</html>