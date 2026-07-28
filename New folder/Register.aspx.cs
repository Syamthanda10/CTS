using System;
using System.Data;
using System.Data.SqlClient;
using System.Runtime.Remoting.Messaging;
using System.Web.UI;

namespace LearnFinityCircle
{
    public partial class Register : Page
    {
        // ✅ Local SQL Express database
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGridView();
                btnUpdate.Enabled = false;
            }
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                   

                    using (SqlCommand cmd = new SqlCommand("AddTutor", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                        cmd.Parameters.AddWithValue("@First_Name", txtFirstName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Last_Name", txtLastName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone_No", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Subject", ddlSubject.SelectedValue);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowMessage("Tutor registered successfully!", "success");
                ClearForm();
                BindGridView();
            }
            catch (Exception ex)
            {
                ShowMessage("Error saving tutor: " + ex.Message, "error");
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                    

                    using (SqlCommand cmd = new SqlCommand("UpdateTutor", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                        cmd.Parameters.AddWithValue("@First_Name", txtFirstName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Last_Name", txtLastName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone_No", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Subject", ddlSubject.SelectedValue);

                        con.Open();
                        int rows = cmd.ExecuteNonQuery();
                        if (rows > 0)
                        {
                            ShowMessage("Tutor updated successfully!", "success");
                            ClearForm();
                            btnUpdate.Enabled = false;
                            btnSave.Enabled = true;
                            BindGridView();
                        }
                        else
                        {
                            ShowMessage("No tutor found with that username.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error updating tutor: " + ex.Message, "error");
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
            btnUpdate.Enabled = false;
            btnSave.Enabled = true;
        }

        protected void GridViewTutors_SelectedIndexChanged(object sender, System.EventArgs e)
        {
            if (GridViewTutors.SelectedDataKey != null)
            {
                txtUsername.Text = GridViewTutors.SelectedDataKey.Value.ToString();
                txtFirstName.Text = GridViewTutors.SelectedRow.Cells[1].Text;
                txtLastName.Text = GridViewTutors.SelectedRow.Cells[2].Text;
                txtPhone.Text = GridViewTutors.SelectedRow.Cells[3].Text;
                txtEmail.Text = GridViewTutors.SelectedRow.Cells[4].Text;
                ddlSubject.SelectedValue = GridViewTutors.SelectedRow.Cells[5].Text;

                txtUsername.ReadOnly = true;
                btnUpdate.Enabled = true;
                btnSave.Enabled = false;
            }
        }

        protected void GridViewTutors_PageIndexChanging(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e)
        {
            GridViewTutors.PageIndex = e.NewPageIndex;
            BindGridView();
        }

        private void BindGridView()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                {
                    string query = "SELECT Username, First_Name, Last_Name, Phone_No, Email, Subject FROM TUTOR ORDER BY Username";
                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    GridViewTutors.DataSource = dt;
                    GridViewTutors.DataBind();
                    lblRecordCount.Text = dt.Rows.Count + " tutor(s) found";
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutors: " + ex.Message, "error");
            }
        }

        private void ClearForm()
        {
            txtUsername.Text = "";
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtPhone.Text = "";
            txtEmail.Text = "";
            ddlSubject.SelectedIndex = 0;
            txtUsername.ReadOnly = false;
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            litMessage.Text = message;
            pnlMessage.CssClass = "status-message " + type;
        }
    }
}

