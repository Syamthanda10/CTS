using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class BookAppointment : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["StudentDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudents();
                LoadSubjects();

                // Set minimum date to today
                calDate.SelectedDate = DateTime.Today;
                calDate.VisibleDate = DateTime.Today;
            }
        }

        private void LoadStudents()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT Student_ID, Username, First_Name, Last_Name, Email FROM STUDENT ORDER BY Username";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    ddlStudent.DataSource = dt;
                    ddlStudent.DataTextField = "Username";
                    ddlStudent.DataValueField = "Student_ID";
                    ddlStudent.DataBind();
                    ddlStudent.Items.Insert(0, new ListItem("-- Select your username --", ""));

                    ddlManageStudent.DataSource = dt.Copy();
                    ddlManageStudent.DataTextField = "Username";
                    ddlManageStudent.DataValueField = "Student_ID";
                    ddlManageStudent.DataBind();
                    ddlManageStudent.Items.Insert(0, new ListItem("-- Select your username --", ""));
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading students: " + ex.Message, true);
            }
        }

        private void LoadSubjects()
        {
            try
            {
                // Since subjects are stored directly in TUTOR table, we'll get distinct subjects
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT DISTINCT Subject FROM TUTOR WHERE Subject IS NOT NULL AND Subject != '' ORDER BY Subject";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    ddlSubject.DataSource = dt;
                    ddlSubject.DataTextField = "Subject";
                    ddlSubject.DataValueField = "Subject";
                    ddlSubject.DataBind();
                    ddlSubject.Items.Insert(0, new ListItem("-- Select a subject --", ""));
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading subjects: " + ex.Message, true);
            }
        }

        protected void ddlStudent_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlStudent.SelectedValue != "")
            {
                LoadStudentInfo(Convert.ToInt32(ddlStudent.SelectedValue));
                ddlSubject.Enabled = true;
            }
            else
            {
                pnlStudentInfo.Visible = false;
                ddlSubject.Enabled = false;
                ddlTutor.Enabled = false;
                btnBook.Enabled = false;
            }
        }

        private void LoadStudentInfo(int studentId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT First_Name, Last_Name, Email FROM STUDENT WHERE Student_ID = @StudentID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@StudentID", studentId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        litStudentName.Text = reader["First_Name"].ToString() + " " + reader["Last_Name"].ToString();
                        litStudentEmail.Text = reader["Email"].ToString();
                        pnlStudentInfo.Visible = true;
                    }
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading student information: " + ex.Message, true);
            }
        }

        protected void ddlSubject_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlSubject.SelectedValue != "")
            {
                LoadTutors(ddlSubject.SelectedValue);
                ddlTutor.Enabled = true;
            }
            else
            {
                ddlTutor.Enabled = false;
                pnlTutorInfo.Visible = false;
                btnBook.Enabled = false;
            }
        }

        private void LoadTutors(string subject)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT Tutor_ID, First_Name, Last_Name, Subject 
                                   FROM TUTOR 
                                   WHERE Subject = @Subject 
                                   ORDER BY First_Name, Last_Name";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Subject", subject);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    ddlTutor.DataSource = dt;
                    ddlTutor.DataTextField = "First_Name";
                    ddlTutor.DataValueField = "Tutor_ID";
                    ddlTutor.DataBind();
                    ddlTutor.Items.Insert(0, new ListItem("-- Select a tutor --", ""));
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutors: " + ex.Message, true);
            }
        }

        protected void ddlTutor_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlTutor.SelectedValue != "")
            {
                LoadTutorInfo(Convert.ToInt32(ddlTutor.SelectedValue));
                btnBook.Enabled = true;
            }
            else
            {
                pnlTutorInfo.Visible = false;
                btnBook.Enabled = false;
            }
        }

        private void LoadTutorInfo(int tutorId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT First_Name, Last_Name, Subject 
                                   FROM TUTOR 
                                   WHERE Tutor_ID = @TutorID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@TutorID", tutorId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        litTutorName.Text = reader["First_Name"].ToString() + " " + reader["Last_Name"].ToString();
                        litTutorSubject.Text = reader["Subject"].ToString();
                        pnlTutorInfo.Visible = true;
                    }
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutor information: " + ex.Message, true);
            }
        }

        protected void calDate_DayRender(object sender, DayRenderEventArgs e)
        {
            // Disable past dates
            if (e.Day.Date < DateTime.Today)
            {
                e.Day.IsSelectable = false;
                e.Cell.ForeColor = System.Drawing.Color.Gray;
            }
        }

        protected void calDate_SelectionChanged(object sender, EventArgs e)
        {
            // Date selection changed - you can add additional validation here
        }

        protected void cvDate_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (calDate.SelectedDate < DateTime.Today)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = @"INSERT INTO APPOINTMENT 
                                       (Tutor_ID, Student_ID, Session_Name, Subject, Group_Size, Appoint_Date) 
                                       VALUES (@TutorID, @StudentID, @SessionName, @Subject, @GroupSize, @AppointDate)";

                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@TutorID", Convert.ToInt32(ddlTutor.SelectedValue));
                        cmd.Parameters.AddWithValue("@StudentID", Convert.ToInt32(ddlStudent.SelectedValue));
                        cmd.Parameters.AddWithValue("@SessionName", txtSessionName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Subject", ddlSubject.SelectedValue);
                        cmd.Parameters.AddWithValue("@GroupSize", Convert.ToInt32(txtGroupSize.Text));
                        cmd.Parameters.AddWithValue("@AppointDate", calDate.SelectedDate);

                        conn.Open();
                        int result = cmd.ExecuteNonQuery();

                        if (result > 0)
                        {
                            ShowMessage("Appointment booked successfully!", false);

                            // Refresh appointments grid if the same student is selected
                            if (ddlManageStudent.SelectedValue == ddlStudent.SelectedValue && ddlManageStudent.SelectedValue != "")
                            {
                                LoadAppointments(Convert.ToInt32(ddlStudent.SelectedValue));
                            }

                            ClearForm();
                        }
                        else
                        {
                            ShowMessage("Failed to book appointment. Please try again.", true);
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Error booking appointment: " + ex.Message, true);
                }
            }
        }

        private void ClearForm()
        {
            ddlStudent.SelectedIndex = 0;
            ddlSubject.SelectedIndex = 0;
            ddlTutor.SelectedIndex = 0;
            txtSessionName.Text = "";
            txtGroupSize.Text = "";
            pnlStudentInfo.Visible = false;
            pnlTutorInfo.Visible = false;
            ddlSubject.Enabled = false;
            ddlTutor.Enabled = false;
            btnBook.Enabled = false;
            calDate.SelectedDate = DateTime.Today;
            calDate.VisibleDate = DateTime.Today;
        }

        protected void ddlManageStudent_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlManageStudent.SelectedValue != "")
            {
                LoadAppointments(Convert.ToInt32(ddlManageStudent.SelectedValue));
            }
            else
            {
                gvAppointments.Visible = false;
                lblNoAppointments.Visible = false;
            }
        }

        private void LoadAppointments(int studentId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT a.Appointment_ID, a.Session_Name, a.Subject, 
                                   t.First_Name + ' ' + t.Last_Name as Tutor_Name, 
                                   a.Appoint_Date, a.Group_Size
                                   FROM APPOINTMENT a
                                   INNER JOIN TUTOR t ON a.Tutor_ID = t.Tutor_ID
                                   WHERE a.Student_ID = @StudentID
                                   ORDER BY a.Appoint_Date DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@StudentID", studentId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        gvAppointments.DataSource = dt;
                        gvAppointments.DataBind();
                        gvAppointments.Visible = true;
                        lblNoAppointments.Visible = false;
                    }
                    else
                    {
                        gvAppointments.Visible = false;
                        lblNoAppointments.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading appointments: " + ex.Message, true);
            }
        }

        protected void gvAppointments_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                Button btnCancel = (Button)e.Row.FindControl("btnCancel");

                if (btnCancel != null)
                {
                    // Prevent cancelling past appointments
                    DateTime appointmentDate = Convert.ToDateTime(DataBinder.Eval(e.Row.DataItem, "Appoint_Date"));
                    if (appointmentDate < DateTime.Today)
                    {
                        btnCancel.Enabled = false;
                        btnCancel.Text = "Past Appointment";
                        btnCancel.CssClass = "btn-cancel-disabled";
                    }
                    else
                    {
                        btnCancel.Enabled = true;
                        btnCancel.Text = "Cancel";
                        btnCancel.CssClass = "btn-cancel";
                    }
                }
            }
        }

        protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelAppointment")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int appointmentId = Convert.ToInt32(gvAppointments.DataKeys[index].Value);

                string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True;Encrypt=True;TrustServerCertificate=True";
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "DELETE FROM Appointments WHERE Appointment_ID=@AppointmentID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@AppointmentID", appointmentId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }

                // Rebind GridView
                BindAppointments(ddlManageStudent.SelectedValue);
            }
        }



        private void BindAppointments(string studentUsername)
        {
            string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True;Encrypt=True;TrustServerCertificate=True";
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT Appointment_ID, Session_Name, Subject, Tutor_Name, Appoint_Date, Group_Size, Status " +
                               "FROM Appointments WHERE Student_Username=@Username ORDER BY Appoint_Date DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Username", studentUsername);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        gvAppointments.DataSource = dt;
                        gvAppointments.DataBind();
                        gvAppointments.Visible = true;
                        lblNoAppointments.Visible = false;
                    }
                    else
                    {
                        gvAppointments.Visible = false;
                        lblNoAppointments.Visible = true;
                    }
                }
            }
        }


        protected void btnBackToDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        private void ShowMessage(string message, bool isError)
        {
            pnlMessage.Visible = true;
            lblMessage.Text = message;
            lblMessage.ForeColor = isError ? System.Drawing.Color.Red : System.Drawing.Color.Green;

            // Auto-hide message after 5 seconds
            ScriptManager.RegisterStartupScript(this, this.GetType(), "hideMessage",
                "setTimeout(function() { document.getElementById('" + pnlMessage.ClientID + "').style.display = 'none'; }, 5000);", true);
        }
    }
}