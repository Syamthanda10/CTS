using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class AppointmentStatus : Page
    {
        // Connection string
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudentsDropdown();
            }
        }

        private void LoadStudentsDropdown()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"SELECT Student_ID, First_Name + ' ' + Last_Name AS FullName 
                                    FROM STUDENT 
                                    ORDER BY FullName";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();

                        ddlStudents.DataSource = reader;
                        ddlStudents.DataTextField = "FullName";
                        ddlStudents.DataValueField = "Student_ID";
                        ddlStudents.DataBind();

                        reader.Close();
                    }
                }

                // Add default item
                ddlStudents.Items.Insert(0, new ListItem("-- Select a Student --", ""));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading students: " + ex.Message, true);
            }
        }

        protected void ddlStudents_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlStudents.SelectedValue != "")
            {
                LoadStudentInfo();
                LoadStudentAppointments();
            }
            else
            {
                pnlStudentInfo.Visible = false;
                pnlAppointments.Visible = false;
            }
        }

        private void LoadStudentInfo()
        {
            try
            {
                int studentId = Convert.ToInt32(ddlStudents.SelectedValue);

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"SELECT First_Name + ' ' + Last_Name AS FullName, Email 
                                    FROM STUDENT 
                                    WHERE Student_ID = @StudentID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StudentID", studentId);
                        conn.Open();

                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.Read())
                        {
                            litStudentName.Text = reader["FullName"].ToString();
                            litStudentEmail.Text = reader["Email"].ToString();
                            pnlStudentInfo.Visible = true;
                        }
                        else
                        {
                            pnlStudentInfo.Visible = false;
                        }

                        reader.Close();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading student information: " + ex.Message, true);
                pnlStudentInfo.Visible = false;
            }
        }

        private void LoadStudentAppointments()
        {
            try
            {
                int studentId = Convert.ToInt32(ddlStudents.SelectedValue);

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    // Fixed SQL query - removed the trailing comma before FROM
                    string query = @"SELECT 
                                        a.Appointment_ID,
                                        a.Session_Name,
                                        a.Subject,
                                        t.First_Name + ' ' + t.Last_Name AS Tutor_Name,
                                        a.Group_Size,
                                        a.Appoint_Date,
                                        a.Status
                                    FROM APPOINTMENT a
                                    INNER JOIN TUTOR t ON a.Tutor_ID = t.Tutor_ID
                                    WHERE a.Student_ID = @StudentID
                                    ORDER BY a.Appoint_Date DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StudentID", studentId);
                        conn.Open();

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
                            ShowMessage("No appointments found for this student.", false);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading appointments: " + ex.Message, true);
                pnlAppointments.Visible = false;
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