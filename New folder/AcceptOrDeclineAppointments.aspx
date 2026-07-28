<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AcceptOrDeclineAppointments.aspx.cs" Inherits="LearnFinityCircle.AcceptOrDeclineAppointments" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Tutor Appointments</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #001f3f; /* Dark blue */
            color: white;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 1200px;
            margin: 30px auto;
            background: white;
            color: #001f3f;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.2);
        }
        h1 { text-align: center; color: #001f3f; margin-bottom: 20px; }
        .tutor-selector { 
            margin-bottom: 20px; 
            text-align: center; 
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
            border: 1px solid #ddd;
        }
        .filters { 
            margin-bottom: 20px; 
            text-align: center; 
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
            border: 1px solid #ddd;
        }
        .filters select, .filters input, .filters button, .tutor-selector select {
            padding: 8px; margin: 5px; border-radius: 5px; border: 1px solid #ccc;
        }
        .filters button, .tutor-selector select {
            background-color: #001f3f;
            color: white;
            cursor: pointer;
        }
        .message-panel { 
            padding: 10px; 
            border-radius: 5px; 
            margin-bottom: 15px; 
            text-align: center; 
            font-weight: bold;
        }
        .message-panel.success { background: #28a745; color: white; }
        .message-panel.error { background: #dc3545; color: white; }
        .section-title { 
            margin-top: 30px; 
            font-size: 20px; 
            font-weight: bold; 
            border-bottom: 2px solid #001f3f; 
            padding-bottom: 5px; 
            color: #001f3f;
        }
        .gridview-container {
            margin-top: 20px;
            overflow-x: auto;
        }
        .gridview {
            width: 100%;
            border-collapse: collapse;
        }
        .gridview th {
            background-color: #001f3f;
            color: white;
            padding: 10px;
            text-align: left;
        }
        .gridview td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .gridview tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .gridview tr:hover {
            background-color: #e9e9e9;
        }
        .btn { 
            padding: 8px 16px; 
            border: none; 
            border-radius: 5px; 
            cursor: pointer; 
            margin: 5px;
        }
        .btn-accept { background: #28a745; color: white; }
        .btn-reject { background: #dc3545; color: white; }
        .btn-home { background: #001f3f; color: white; }
        .no-data {
            text-align: center;
            padding: 20px;
            font-style: italic;
            color: #6c757d;
        }
        .home-container {
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>Manage Tutor Appointments</h1>

            <!-- Message Panel -->
            <asp:Panel ID="pnlMessage" runat="server" CssClass="message-panel" Visible="false">
                <asp:Label ID="lblMessage" runat="server" />
            </asp:Panel>

            <!-- Tutor Selector -->
            <div class="tutor-selector">
                <asp:Label ID="lblSelectTutor" runat="server" Text="Select Tutor: " Font-Bold="true" />
                <asp:DropDownList ID="ddlTutor" runat="server" AutoPostBack="true" 
                    OnSelectedIndexChanged="ddlTutor_SelectedIndexChanged">
                </asp:DropDownList>
            </div>

            <!-- Filters (only show when tutor is selected) -->
            <asp:Panel ID="pnlFilters" runat="server" Visible="false" CssClass="filters">
                <asp:Label ID="lblSubject" runat="server" Text="Subject: " />
                <asp:DropDownList ID="ddlSubject" runat="server" AutoPostBack="true" 
                    OnSelectedIndexChanged="ddlSubject_SelectedIndexChanged"></asp:DropDownList>
                
                <asp:Label ID="lblStatus" runat="server" Text="Status: " />
                <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" 
                    OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                    <asp:ListItem Text="All Statuses" Value="" />
                    <asp:ListItem Text="Pending" Value="Pending" Selected="True" />
                    <asp:ListItem Text="Accepted" Value="Accepted" />
                    <asp:ListItem Text="Rejected" Value="Rejected" />
                </asp:DropDownList>
                
                <asp:Label ID="lblDate" runat="server" Text="Date: " />
                <asp:TextBox ID="txtDate" runat="server" placeholder="yyyy-mm-dd" TextMode="Date"></asp:TextBox>
                
                <asp:Button ID="btnApplyFilters" runat="server" Text="Apply Filters" 
                    OnClick="btnApplyFilters_Click" />
            </asp:Panel>

            <!-- Appointments GridView (only show when tutor is selected) -->
            <asp:Panel ID="pnlAppointments" runat="server" Visible="false">
                <div class="section-title">Appointments</div>
                <div class="gridview-container">
                    <asp:GridView ID="gvAppointments" runat="server" AutoGenerateColumns="False" 
                        CssClass="gridview" OnRowCommand="gvAppointments_RowCommand" DataKeyNames="Appointment_ID">
                        <Columns>
                            <asp:BoundField DataField="Appointment_ID" HeaderText="ID" Visible="false" />
                            <asp:BoundField DataField="Session_Name" HeaderText="Session Name" />
                            <asp:BoundField DataField="Subject" HeaderText="Subject" />
                            <asp:BoundField DataField="Group_Size" HeaderText="Group Size" />
                            <asp:BoundField DataField="Appoint_Date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="StudentName" HeaderText="Student" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnAccept" runat="server" Text="Accept" CommandName="Accept" 
                                        CommandArgument='<%# Eval("Appointment_ID") %>' CssClass="btn btn-accept" 
                                        Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                                    <asp:Button ID="btnReject" runat="server" Text="Reject" CommandName="Reject" 
                                        CommandArgument='<%# Eval("Appointment_ID") %>' CssClass="btn btn-reject" 
                                        Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="no-data">No appointments found matching your criteria.</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </asp:Panel>

            <!-- Back to Home Button -->
            <div class="home-container">
                <asp:Button ID="btnBackHome" runat="server" Text="Back to Home" 
                    CssClass="btn btn-home" OnClick="btnBackHome_Click" />
            </div>
        </div>
    </form>
</body>
</html>
