using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace LearnFinityCircle
{
    public partial class AcceptOrDeclineAppointments : System.Web.UI.Page
    {
        // Connection string
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";
        private int tutorId = 0; // Will be set based on selection

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTutors();
            }
        }

        private void LoadTutors()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT Tutor_ID, First_Name + ' ' + Last_Name AS TutorName FROM TUTOR ORDER BY TutorName";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlTutor.DataSource = reader;
                    ddlTutor.DataTextField = "TutorName";
                    ddlTutor.DataValueField = "Tutor_ID";
                    ddlTutor.DataBind();
                    reader.Close();
                }
                ddlTutor.Items.Insert(0, new ListItem("-- Select Tutor --", "0"));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutors: " + ex.Message, true);
            }
        }

        protected void ddlTutor_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlTutor.SelectedValue != "0")
            {
                tutorId = Convert.ToInt32(ddlTutor.SelectedValue);
                pnlFilters.Visible = true;
                pnlAppointments.Visible = true;
                LoadSubjects();
                LoadAppointments();
            }
            else
            {
                pnlFilters.Visible = false;
                pnlAppointments.Visible = false;
            }
        }

        private void LoadSubjects()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT DISTINCT Subject FROM TUTOR WHERE Tutor_ID = @TutorID ORDER BY Subject";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@TutorID", tutorId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlSubject.DataSource = reader;
                    ddlSubject.DataTextField = "Subject";
                    ddlSubject.DataValueField = "Subject";
                    ddlSubject.DataBind();
                    reader.Close();
                }
                ddlSubject.Items.Insert(0, new ListItem("All Subjects", ""));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading subjects: " + ex.Message, true);
            }
        }

        private void LoadAppointments()
        {
            try
            {
                if (tutorId == 0)
                    return;

                string subjectFilter = ddlSubject.SelectedValue;
                string statusFilter = ddlStatus.SelectedValue;
                string dateFilter = txtDate.Text.Trim();

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"
                        SELECT a.Appointment_ID, a.Session_Name, a.Subject, a.Group_Size, 
                               a.Appoint_Date, a.Status,
                               s.First_Name + ' ' + s.Last_Name AS StudentName
                        FROM APPOINTMENT a
                        INNER JOIN STUDENT s ON a.Student_ID = s.Student_ID
                        WHERE a.Tutor_ID = @TutorID
                        AND (@Subject = '' OR a.Subject = @Subject)
                        AND (@Status = '' OR a.Status = @Status)
                        AND (@Date = '' OR CONVERT(DATE, a.Appoint_Date) = CONVERT(DATE, @Date))
                        ORDER BY a.Appoint_Date DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@TutorID", tutorId);
                    cmd.Parameters.AddWithValue("@Subject", subjectFilter ?? "");
                    cmd.Parameters.AddWithValue("@Status", statusFilter ?? "");
                    cmd.Parameters.AddWithValue("@Date", string.IsNullOrEmpty(dateFilter) ? "" : dateFilter);

                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvAppointments.DataSource = dt;
                    gvAppointments.DataBind();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading appointments: " + ex.Message, true);
            }
        }

        protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Accept" || e.CommandName == "Reject")
            {
                int appointmentId = Convert.ToInt32(e.CommandArgument);
                string newStatus = e.CommandName == "Accept" ? "Accepted" : "Rejected";

                try
                {
                    using (SqlConnection conn = new SqlConnection(constr))
                    {
                        string query = "UPDATE APPOINTMENT SET Status = @Status WHERE Appointment_ID = @AppointmentID";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@AppointmentID", appointmentId);
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();
                        if (rowsAffected > 0)
                            ShowMessage("Appointment " + newStatus.ToLower() + " successfully!", false);
                        else
                            ShowMessage("Failed to update appointment status.", true);
                    }
                    LoadAppointments(); // Refresh the grid
                }
                catch (Exception ex)
                {
                    ShowMessage("Error updating appointment: " + ex.Message, true);
                }
            }
        }

        protected void ddlSubject_SelectedIndexChanged(object sender, EventArgs e) => LoadAppointments();
        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e) => LoadAppointments();
        protected void btnApplyFilters_Click(object sender, EventArgs e)
        {
            LoadAppointments();
        }

        private void ShowMessage(string message, bool isError)
        {
            pnlMessage.CssClass = isError ? "message-panel error" : "message-panel success";
            lblMessage.Text = message;
            pnlMessage.Visible = true;

            // Hide message after 5 seconds
            ScriptManager.RegisterStartupScript(this, this.GetType(), "hideMessage",
                "setTimeout(function() { document.getElementById('" + pnlMessage.ClientID + "').style.display = 'none'; }, 5000);", true);
        }

        protected void btnBackHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}