using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class AttendanceManagement : Page
    {
        // Connection string
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTutorsDropdown();
                calDate.SelectedDate = DateTime.Today;
                calDate.VisibleDate = DateTime.Today;
                litSelectedDate.Text = DateTime.Today.ToString("MMM dd, yyyy");
            }
        }

        private void LoadTutorsDropdown()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"SELECT Tutor_ID, First_Name + ' ' + Last_Name AS FullName 
                                     FROM TUTOR 
                                     ORDER BY FullName";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    ddlTutors.DataSource = reader;
                    ddlTutors.DataTextField = "FullName";
                    ddlTutors.DataValueField = "Tutor_ID";
                    ddlTutors.DataBind();
                    reader.Close();
                }
                ddlTutors.Items.Insert(0, new ListItem("-- Select a Tutor --", ""));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutors: " + ex.Message, true);
            }
        }

        protected void ddlTutors_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlTutors.SelectedValue))
                LoadTutorAppointments();
            else
                pnlAppointments.Visible = false;
        }

        protected void calDate_SelectionChanged(object sender, EventArgs e)
        {
            litSelectedDate.Text = calDate.SelectedDate.ToString("MMM dd, yyyy");
            if (!string.IsNullOrEmpty(ddlTutors.SelectedValue))
                LoadTutorAppointments();
        }

        protected void calDate_DayRender(object sender, DayRenderEventArgs e)
        {
            // Highlight today's date
            if (e.Day.Date == DateTime.Today)
            {
                e.Cell.BackColor = System.Drawing.Color.LightBlue;
            }

            // Highlight selected date
            if (e.Day.Date == calDate.SelectedDate)
            {
                e.Cell.BackColor = System.Drawing.Color.FromArgb(21, 101, 192);
                e.Cell.ForeColor = System.Drawing.Color.White;
            }
        }

        private void LoadTutorAppointments()
        {
            try
            {
                int tutorId = Convert.ToInt32(ddlTutors.SelectedValue);
                DateTime selectedDate = calDate.SelectedDate;

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"
                        SELECT 
                            a.Appointment_ID,
                            a.Student_ID,
                            a.Session_Name,
                            a.Subject,
                            s.First_Name + ' ' + s.Last_Name AS Student_Name,
                            a.Group_Size,
                            a.Appoint_Date,
                            ISNULL(at.Attended, 0) AS Attended
                        FROM APPOINTMENT a
                        INNER JOIN STUDENT s ON a.Student_ID = s.Student_ID
                        LEFT JOIN ATTENDANCE at 
                            ON a.Appointment_ID = at.Appointment_ID 
                           AND s.Student_ID = at.Student_ID
                        WHERE a.Tutor_ID = @TutorID
                        AND CONVERT(DATE, a.Appoint_Date) = @SelectedDate
                        ORDER BY a.Appoint_Date";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@TutorID", tutorId);
                    cmd.Parameters.AddWithValue("@SelectedDate", selectedDate);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        gvAppointments.DataSource = dt;
                        gvAppointments.DataBind();
                        pnlAppointments.Visible = true;
                    }
                    else
                    {
                        pnlAppointments.Visible = false;
                        ShowMessage("No appointments found for the selected date.", false);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading appointments: " + ex.Message, true);
                pnlAppointments.Visible = false;
            }
        }

        protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Mark" || e.CommandName == "Unmark")
            {
                // Parse the command argument
                string[] args = e.CommandArgument.ToString().Split('|');
                int appointmentId = Convert.ToInt32(args[0]);
                int studentId = Convert.ToInt32(args[1]);
                bool attended = e.CommandName == "Mark";

                try
                {
                    using (SqlConnection conn = new SqlConnection(constr))
                    {
                        conn.Open();

                        // Check if record exists
                        string checkQuery = @"SELECT COUNT(*) 
                                              FROM ATTENDANCE 
                                              WHERE Appointment_ID = @AppointmentID AND Student_ID = @StudentID";
                        SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
                        checkCmd.Parameters.AddWithValue("@AppointmentID", appointmentId);
                        checkCmd.Parameters.AddWithValue("@StudentID", studentId);
                        int count = (int)checkCmd.ExecuteScalar();

                        string query;
                        if (count > 0)
                            query = @"UPDATE ATTENDANCE 
                                      SET Attended = @Attended 
                                      WHERE Appointment_ID = @AppointmentID AND Student_ID = @StudentID";
                        else
                            query = @"INSERT INTO ATTENDANCE (Appointment_ID, Student_ID, Attended) 
                                      VALUES (@AppointmentID, @StudentID, @Attended)";

                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@AppointmentID", appointmentId);
                        cmd.Parameters.AddWithValue("@StudentID", studentId);
                        cmd.Parameters.AddWithValue("@Attended", attended);

                        int rows = cmd.ExecuteNonQuery();
                        if (rows > 0)
                        {
                            ShowMessage("Attendance updated successfully!", false);
                            LoadTutorAppointments(); // Refresh the grid
                        }
                        else
                        {
                            ShowMessage("Failed to update attendance.", true);
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Error updating attendance: " + ex.Message, true);
                }
            }
        }

        private void ShowMessage(string message, bool isError)
        {
            pnlMessage.CssClass = isError ? "status-message status-error" : "status-message status-success";
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }
    }
}