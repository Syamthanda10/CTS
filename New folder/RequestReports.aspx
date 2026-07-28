<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestReports.aspx.cs" Inherits="LearnFinityCircle.RequestReports" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Session Reports - LearnFinity Circle</title>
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
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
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
        
        .report-form {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 8px;
            margin-bottom: 25px;
            border: 1px solid #e0e0e0;
        }
        
        .form-title {
            color: #1565c0;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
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
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
            box-sizing: border-box;
        }
        
        .date-range {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        
        .report-type {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .radio-option {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-generate {
            background: #28a745;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            font-size: 16px;
            transition: background 0.3s;
            width: 100%;
            margin-top: 10px;
        }
        
        .btn-generate:hover {
            background: #218838;
        }
        
        .report-results {
            margin-top: 30px;
        }
        
        .results-title {
            color: #1565c0;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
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
        
        .no-data {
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
        
        @media (max-width: 768px) {
            .date-range {
                grid-template-columns: 1fr;
            }
            
            .report-type {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Session Reports</h2>
                <asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/Default.aspx" CssClass="btn-back">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </asp:HyperLink>
            </div>
            
            <!-- Status Message -->
            <asp:Panel ID="pnlMessage" runat="server" CssClass="status-message" Visible="false">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>
            
            <!-- Report Form -->
            <div class="report-form">
                <h3 class="form-title">Number of Sessions per Tutor</h3>
                
                <div class="form-group">
                    <label for="ddlTutor">Select Tutor</label>
                    <asp:DropDownList ID="ddlTutor" runat="server">
                        <asp:ListItem Text="-- Select Tutor --" Value="" Selected="True"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                
                <div class="form-group">
                    <label>Select Time Period</label>
                    <div class="date-range">
                        <div>
                            <label for="txtStartDate">Start Date</label>
                            <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date"></asp:TextBox>
                        </div>
                        <div>
                            <label for="txtEndDate">End Date</label>
                            <asp:TextBox ID="txtEndDate" runat="server" TextMode="Date"></asp:TextBox>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Report Type</label>
                    <div class="report-type">
                        <div class="radio-option">
                            <asp:RadioButton ID="rbSummarized" runat="server" GroupName="ReportType" Checked="true" />
                            <label for="rbSummarized" style="font-weight: normal;">Summarized Report</label>
                        </div>
                        <div class="radio-option">
                            <asp:RadioButton ID="rbDetailed" runat="server" GroupName="ReportType" />
                            <label for="rbDetailed" style="font-weight: normal;">Detailed Report</label>
                        </div>
                    </div>
                </div>
                
                <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report" CssClass="btn-generate" OnClick="btnGenerateReport_Click" />
            </div>
            
            <!-- Report Results -->
            <asp:Panel ID="pnlResults" runat="server" Visible="false" CssClass="report-results">
                <h3 class="results-title">Report Results</h3>
                <p><strong>Time Period:</strong> <asp:Literal ID="litReportPeriod" runat="server"></asp:Literal></p>
                <p><strong>Report Type:</strong> <asp:Literal ID="litReportType" runat="server"></asp:Literal></p>
                
                <!-- Summarized Report -->
                <asp:Panel ID="pnlSummarized" runat="server" Visible="false">
                    <h4>Summarized Report - Session Count by Tutor</h4>
                    <asp:GridView ID="gvSummarized" runat="server" CssClass="gridview" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="TutorName" HeaderText="Tutor Name" />
                            <asp:BoundField DataField="SessionCount" HeaderText="Number of Sessions" />
                            <asp:BoundField DataField="TotalStudents" HeaderText="Total Students" />
                            <asp:BoundField DataField="AverageGroupSize" HeaderText="Average Group Size" DataFormatString="{0:F1}" />
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="no-data">
                                No data found for the selected criteria.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </asp:Panel>
                
                <!-- Detailed Report -->
                <asp:Panel ID="pnlDetailed" runat="server" Visible="false">
                    <h4>Detailed Report - All Sessions</h4>
                    <asp:GridView ID="gvDetailed" runat="server" CssClass="gridview" AutoGenerateColumns="False">
                        <Columns>
                         
                                <asp:BoundField DataField="TutorName" HeaderText="Tutor" />
                                <asp:BoundField DataField="SessionName" HeaderText="Session" />
                                <asp:BoundField DataField="Subject" HeaderText="Subject" />
                                <asp:BoundField DataField="StudentName" HeaderText="Student" />
                                <asp:BoundField DataField="Group_Size" HeaderText="Group Size" />
                                <asp:BoundField DataField="AppointDate" HeaderText="Appointment Date" DataFormatString="{0:MM/dd/yyyy}" />
                            </Columns>
                       
                        
                        <EmptyDataTemplate>
                            <div class="no-data">
                                No data found for the selected criteria.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </asp:Panel>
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