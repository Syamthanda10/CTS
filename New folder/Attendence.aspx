<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendence.aspx.cs" Inherits="LearnFinityCircle.AttendanceManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Attendance Management</title>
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
            max-width: 1200px;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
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
        
        .form-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            border: 1px solid #e0e0e0;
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
        
        select, input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        
        .calendar-container {
            margin-top: 20px;
            padding: 15px;
            background: white;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
        }
        
        .calendar-title {
            text-align: center;
            color: #1565c0;
            margin-bottom: 15px;
            font-weight: bold;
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
        
        .btn-action {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        
        .btn-mark {
            background: #28a745;
            color: white;
        }
        
        .btn-unmark {
            background: #dc3545;
            color: white;
        }
        
        .attendance-status {
            padding: 5px 10px;
            border-radius: 4px;
            font-weight: bold;
            display: inline-block;
        }
        
        .attended {
            background: #d4edda;
            color: #155724;
        }
        
        .not-attended {
            background: #f8d7da;
            color: #721c24;
        }
        
        .no-appointments {
            text-align: center;
            padding: 30px;
            color: #666;
            font-style: italic;
        }
        
        .footer {
            text-align: center;
            margin-top: 30px;
            color: #fff;
            font-size: 14px;
        }
        
        .calendar-style {
            width: 100%;
            margin: 0 auto;
        }
        
        .calendar-style td {
            padding: 5px;
        }
        
        .calendar-style th {
            background: #1565c0;
            color: white;
            padding: 8px;
        }
        
        .calendar-style .today {
            background: #e8f4ff;
            font-weight: bold;
        }
        
        .calendar-style .selected {
            background: #1565c0;
            color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Attendance Management</h2>
                <asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/Default.aspx" CssClass="btn-back">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </asp:HyperLink>
            </div>
            
            <!-- Status Message -->
            <asp:Panel ID="pnlMessage" runat="server" CssClass="status-message" Visible="false">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>
            
            <!-- Tutor Selection -->
            <div class="form-section">
                <div class="form-group">
                    <label for="ddlTutors">Select Tutor</label>
                    <asp:DropDownList ID="ddlTutors" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlTutors_SelectedIndexChanged">
                        <asp:ListItem Text="-- Select a Tutor --" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </div>
                
                <!-- Date Selection -->
                <div class="form-group">
                    <label for="calDate">Select Date for Attendance</label>
                    <div class="calendar-container">
                        <div class="calendar-title">Click on a date to view appointments</div>
                        <asp:Calendar ID="calDate" runat="server" CssClass="calendar-style" 
                            OnDayRender="calDate_DayRender" OnSelectionChanged="calDate_SelectionChanged">
                            <TitleStyle BackColor="#1565c0" ForeColor="White" Font-Bold="true" />
                            <SelectedDayStyle BackColor="#0a2463" ForeColor="White" Font-Bold="true" />
                            <TodayDayStyle BackColor="#e8f4ff" ForeColor="#1565c0" Font-Bold="true" />
                            <OtherMonthDayStyle ForeColor="#cccccc" />
                        </asp:Calendar>
                    </div>
                </div>
            </div>
            
            <!-- Appointments -->
            <asp:Panel ID="pnlAppointments" runat="server" Visible="false">
                <h3>Appointments for <asp:Literal ID="litSelectedDate" runat="server"></asp:Literal></h3>
                <asp:GridView ID="gvAppointments" runat="server" CssClass="gridview" AutoGenerateColumns="False" 
                    OnRowCommand="gvAppointments_RowCommand" DataKeyNames="Appointment_ID,Student_ID">
                    <Columns>
                        <asp:BoundField DataField="Student_Name" HeaderText="Student" />
                        <asp:BoundField DataField="Session_Name" HeaderText="Session" />
                        <asp:BoundField DataField="Subject" HeaderText="Subject" />
                        <asp:BoundField DataField="Group_Size" HeaderText="Group Size" />
                        <asp:BoundField DataField="Appoint_Date" HeaderText="Time" DataFormatString="{0:hh:mm tt}" />
                        <asp:TemplateField HeaderText="Attendance Status">
                            <ItemTemplate>
                                <span class='attendance-status <%# Convert.ToBoolean(Eval("Attended")) ? "attended" : "not-attended" %>'>
                                    <%# Convert.ToBoolean(Eval("Attended")) ? "Present" : "Absent" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnToggle" runat="server" 
                                    Text='<%# Convert.ToBoolean(Eval("Attended")) ? "Mark Absent" : "Mark Present" %>'
                                    CssClass='<%# Convert.ToBoolean(Eval("Attended")) ? "btn-action btn-unmark" : "btn-action btn-mark" %>'
                                    CommandName='<%# Convert.ToBoolean(Eval("Attended")) ? "Unmark" : "Mark" %>'
                                    CommandArgument='<%# Eval("Appointment_ID") + "|" + Eval("Student_ID") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="no-appointments">
                            No appointments found for the selected date.
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </asp:Panel>
        </div>
        
        <div class="footer">
            <p>&copy; 2025 LearnFinity Circle. All rights reserved.</p>
        </div>
    </form>
    
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"/>
</body>
</html>