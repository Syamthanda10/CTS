using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class DeleteTutor : Page
    {
        
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTutorsDropdown();
            }
        }

        private void LoadTutorsDropdown()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"SELECT Tutor_ID, First_Name + ' ' + Last_Name AS FullName, Subject 
                                    FROM TUTOR 
                                    ORDER BY FullName";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();

                        ddlTutors.DataSource = reader;
                        ddlTutors.DataTextField = "FullName";
                        ddlTutors.DataValueField = "Tutor_ID";
                        ddlTutors.DataBind();

                        reader.Close();
                    }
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
            if (ddlTutors.SelectedValue != "")
            {
                LoadTutorDetails();
                btnDelete.Enabled = true;
            }
            else
            {
                pnlTutorDetails.Visible = false;
                btnDelete.Enabled = false;
            }
        }

        private void LoadTutorDetails()
        {
            try
            {
                int tutorId = Convert.ToInt32(ddlTutors.SelectedValue);

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    
                    string query = @"SELECT First_Name + ' ' + Last_Name AS FullName, Subject, Email  FROM TUTOR   WHERE Tutor_ID = @TutorID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@TutorID", tutorId);
                        conn.Open();

                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.Read())
                        {
                            litName.Text = reader["FullName"].ToString();
                            litSubject.Text = reader["Subject"].ToString();
                            litEmail.Text = reader["Email"].ToString();

                            reader.Close();

                            // Get appointment count
                            string appointmentQuery = @"SELECT COUNT(*) AS AppointmentCount FROM APPOINTMENT  WHERE Tutor_ID = @TutorID";

                            using (SqlCommand appointmentCmd = new SqlCommand(appointmentQuery, conn))
                            {
                                appointmentCmd.Parameters.AddWithValue("@TutorID", tutorId);
                                int appointmentCount = (int)appointmentCmd.ExecuteScalar();
                                litAppointments.Text = appointmentCount + " appointment(s)";
                            }

                            pnlTutorDetails.Visible = true;
                        }
                        else
                        {
                            pnlTutorDetails.Visible = false;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutor details: " + ex.Message, true);
                pnlTutorDetails.Visible = false;
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (ddlTutors.SelectedValue == "")
            {
                ShowMessage("Please select a tutor to delete.", true);
                return;
            }

            try
            {
                int tutorId = Convert.ToInt32(ddlTutors.SelectedValue);
                string tutorName = ddlTutors.SelectedItem.Text;

                
                if (TutorHasAppointments(tutorId))
                {
                    ShowMessage("Cannot delete tutor. This tutor has existing appointments. Please reassign or delete appointments first.", true);
                    return;
                }

                // Delete tutor from database
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "DELETE FROM TUTOR WHERE Tutor_ID = @TutorID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@TutorID", tutorId);
                        conn.Open();

                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowMessage($"Tutor '{tutorName}' has been successfully deleted.", false);

                            // Refresh the dropdown
                            LoadTutorsDropdown();
                            pnlTutorDetails.Visible = false;
                            btnDelete.Enabled = false;
                        }
                        else
                        {
                            ShowMessage("Failed to delete tutor. Please try again.", true);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error deleting tutor: " + ex.Message, true);
            }
        }

        private bool TutorHasAppointments(int tutorId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT COUNT(*) FROM APPOINTMENT WHERE Tutor_ID = @TutorID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@TutorID", tutorId);
                        conn.Open();

                        int appointmentCount = (int)cmd.ExecuteScalar();
                        return appointmentCount > 0;
                    }
                }
            }
            catch
            {
                // If there's an error checking, assume tutor has appointments to be safe
                return true;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Reset the form
            ddlTutors.SelectedIndex = 0;
            pnlTutorDetails.Visible = false;
            btnDelete.Enabled = false;
            pnlMessage.Visible = false;
        }

        private void ShowMessage(string message, bool isError)
        {
            pnlMessage.CssClass = isError ? "status-message status-error" : "status-message status-success";
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}