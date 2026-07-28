using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class StudentMaintenanceForm : Page
    {
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudentDropdowns();
                LoadStudentData();
            }
        }

        // Load dropdowns
        private void LoadStudentDropdowns()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT Student_ID, Username FROM STUDENT ORDER BY Student_ID";
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Update Dropdown
                    ddlStudent_ID.DataSource = dt;
                    ddlStudent_ID.DataTextField = "Student_ID";
                    ddlStudent_ID.DataValueField = "Student_ID";
                    ddlStudent_ID.DataBind();
                    ddlStudent_ID.Items.Insert(0, new ListItem("SELECT YOUR STUDENT ID", ""));

                    // Delete Dropdown
                    ddlStudent_Delete.DataSource = dt;
                    ddlStudent_Delete.DataTextField = "Student_ID";
                    ddlStudent_Delete.DataValueField = "Student_ID";
                    ddlStudent_Delete.DataBind();
                    ddlStudent_Delete.Items.Insert(0, new ListItem("SELECT YOUR STUDENT ID", ""));
                }
            }
            catch
            {
                ShowMessage("We couldn’t load the student list. Please try again later.", true);
            }
        }

        // Load grid
        private void LoadStudentData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT Student_ID, First_Name, Last_Name, Phone_No, Email, Username, Gurdian_PhoneNo FROM STUDENT ORDER BY Student_ID";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvStudents.DataSource = dt;
                        gvStudents.DataBind();

                        ShowMessage($"Loaded {dt.Rows.Count} student records.", false);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading student data: " + ex.Message, true);
            }
        }

        // Name validation
        private bool IsValidName(string name)
        {
            return Regex.IsMatch(name, @"^[A-Za-z\s]+$");
        }

        // Phone validation
        private bool IsValidPhone(string phone)
        {
            return Regex.IsMatch(phone, @"^\d{10}$");
        }

        // Update dropdown changed
        protected void ddlStudent_ID_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlStudent_ID.SelectedIndex > 0)
                LoadStudentDetails(ddlStudent_ID.SelectedValue);
            else
                ClearUpdateForm();
        }

        private void LoadStudentDetails(string studentId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT First_Name, Last_Name, Phone_No, Email, Username, Gurdian_PhoneNo " +
                                   "FROM STUDENT WHERE Student_ID = @StudentID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StudentID", studentId);
                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();

                        if (reader.Read())
                        {
                            txtFNameS1.Text = reader["First_Name"].ToString();
                            txtLNameS1.Text = reader["Last_Name"].ToString();
                            txtPhoneNoS1.Text = reader["Phone_No"].ToString();
                            txtEmailS1.Text = reader["Email"].ToString();
                            txtUsernameS1.Text = reader["Username"].ToString();
                            txtGaurdian1.Text = reader["Gurdian_PhoneNo"].ToString();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading student details: " + ex.Message, true);
            }
        }

        // Add Student
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!IsValidName(txtFNameS.Text.Trim()) || !IsValidName(txtLNameS.Text.Trim()))
            {
                ShowMessage("First and Last name must contain only letters.", true);
                return;
            }

            if (!IsValidPhone(txtPhoneNoS.Text.Trim()))
            {
                ShowMessage("Phone number must contain exactly 10 digits.", true);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "INSERT INTO STUDENT (First_Name, Last_Name, Phone_No, Email, Username, Gurdian_PhoneNo) " +
                                   "VALUES (@FirstName, @LastName, @Phone, @Email, @Username, @gurdainNo)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@FirstName", txtFNameS.Text.Trim());
                        cmd.Parameters.AddWithValue("@LastName", txtLNameS.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhoneNoS.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmailS.Text.Trim());
                        cmd.Parameters.AddWithValue("@Username", txtUserNameS.Text.Trim());
                        cmd.Parameters.AddWithValue("@gurdainNo", txtGPhoneNo.Text.Trim());

                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowMessage("Student added successfully!", false);
                            ClearAddForm();
                            LoadStudentDropdowns();
                            LoadStudentData();
                        }
                        else
                        {
                            ShowMessage("We could not add this student.", true);
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                ShowMessage("Database error: " + ex.Message, true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        // Update Student
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (ddlStudent_ID.SelectedIndex <= 0)
            {
                ShowMessage("Please select a student to update.", true);
                return;
            }

            if (!IsValidName(txtFNameS1.Text.Trim()) || !IsValidName(txtLNameS1.Text.Trim()))
            {
                ShowMessage("First and Last name must contain only letters.", true);
                return;
            }

            if (!IsValidPhone(txtPhoneNoS1.Text.Trim()))
            {
                ShowMessage("Phone number must contain exactly 10 digits.", true);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "UPDATE STUDENT SET First_Name = @FirstName, Last_Name = @LastName, " +
                                   "Phone_No = @Phone, Email = @Email, Username = @Username, " +
                                   "Gurdian_PhoneNo = @GurdainPhone WHERE Student_ID = @StudentID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StudentID", ddlStudent_ID.SelectedValue);
                        cmd.Parameters.AddWithValue("@FirstName", txtFNameS1.Text.Trim());
                        cmd.Parameters.AddWithValue("@LastName", txtLNameS1.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhoneNoS1.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmailS1.Text.Trim());
                        cmd.Parameters.AddWithValue("@Username", txtUsernameS1.Text.Trim());
                        cmd.Parameters.AddWithValue("@GurdainPhone", txtGaurdian1.Text.Trim());

                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowMessage("Student updated successfully!", false);
                            ClearUpdateForm();
                            LoadStudentData();
                        }
                        else
                        {
                            ShowMessage("No student was updated. Please check the Student ID.", true);
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                ShowMessage("Database error: " + ex.Message, true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        // Delete Student
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                ShowMessage("Please complete the confirmation.", true);
                return;
            }

            if (ddlStudent_Delete.SelectedIndex <= 0)
            {
                ShowMessage("Please select a student to delete.", true);
                return;
            }

            var confirm = (txtConfirmDelete.Text ?? string.Empty).Trim();
            if (!string.Equals(confirm, "DELETE", StringComparison.OrdinalIgnoreCase))
            {
                ShowMessage("Type 'DELETE' (without quotes) to confirm.", true);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                using (SqlCommand cmd = new SqlCommand("DELETE FROM STUDENT WHERE Student_ID = @StudentID", conn))
                {
                    cmd.Parameters.AddWithValue("@StudentID", ddlStudent_Delete.SelectedValue);
                    conn.Open();
                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        ShowMessage("Student deleted successfully!", false);

                        txtConfirmDelete.Text = string.Empty;
                        ddlStudent_Delete.SelectedIndex = 0;

                        LoadStudentDropdowns();
                        LoadStudentData();
                    }
                    else
                    {
                        ShowMessage("No student was deleted. Please recheck the selection.", true);
                    }
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                    ShowMessage("This student cannot be deleted because related records exist. Remove related records first.", true);
                else
                    ShowMessage("Database error while deleting: " + ex.Message, true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error deleting student: " + ex.Message, true);
            }
        }

        protected void gvStudents_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
                e.Row.Attributes["style"] = "cursor:pointer";
        }

        private void ShowMessage(string message, bool isError)
        {
            pnlMessage.CssClass = isError ? "message-panel error" : "message-panel success";
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }

        private void ClearAddForm()
        {
            txtFNameS.Text = "";
            txtLNameS.Text = "";
            txtPhoneNoS.Text = "";
            txtEmailS.Text = "";
            txtUserNameS.Text = "";
            txtGPhoneNo.Text = "";
        }

        private void ClearUpdateForm()
        {
            txtFNameS1.Text = "";
            txtLNameS1.Text = "";
            txtPhoneNoS1.Text = "";
            txtEmailS1.Text = "";
            txtUsernameS1.Text = "";
            txtGaurdian1.Text = "";
            ddlStudent_ID.SelectedIndex = 0;
        }

        protected void btnBackToDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx"); // Change "Default.aspx" to your dashboard page name if different
        }
    }
}
