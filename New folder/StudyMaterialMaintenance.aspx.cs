using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class StudyMaterialMaintenance : Page
    {
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";
        string uploadFolderPath = "~/Uploads/StudyMaterials/";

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
                    string query = @"SELECT Tutor_ID, First_Name + ' ' + Last_Name AS FullName FROM TUTOR ORDER BY FullName";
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
            if (!string.IsNullOrEmpty(ddlTutors.SelectedValue))
            {
                pnlUploadForm.Visible = true;
                LoadSubjects();
                LoadStudyMaterials();
            }
            else
            {
                pnlUploadForm.Visible = false;
                pnlMaterials.Visible = false;
            }
        }

        private void LoadSubjects()
        {
            try
            {
                // Clear existing items
                ddlSubject.Items.Clear();

                // Add predefined subjects
                ddlSubject.Items.Add(new ListItem("-- Select Subject --", ""));
                ddlSubject.Items.Add(new ListItem("Business Studies", "Business Studies"));
                ddlSubject.Items.Add(new ListItem("Accounting", "Accounting"));
                ddlSubject.Items.Add(new ListItem("Mathematics", "Mathematics"));
                ddlSubject.Items.Add(new ListItem("Life Science", "Life Science"));
                ddlSubject.Items.Add(new ListItem("Physical Science", "Physical Science"));

                // Add any additional subjects from the database
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT DISTINCT Subject FROM STUDY_MATERIAL ORDER BY Subject";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        while (reader.Read())
                        {
                            string subject = reader["Subject"].ToString();
                            // Avoid duplicates
                            if (!ddlSubject.Items.Contains(new ListItem(subject, subject)))
                            {
                                ddlSubject.Items.Add(new ListItem(subject, subject));
                            }
                        }
                        reader.Close();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading subjects: " + ex.Message, true);
            }
        }


        private void LoadStudyMaterials()
        {
            try
            {
                int tutorId = Convert.ToInt32(ddlTutors.SelectedValue);
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"SELECT Material_ID, Title, Subject, Type, File_Path, Uploaded_Date 
                                     FROM STUDY_MATERIAL WHERE Tutor_ID=@TutorID ORDER BY Uploaded_Date DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@TutorID", tutorId);
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        rptMaterials.DataSource = dt;
                        rptMaterials.DataBind();
                        pnlMaterials.Visible = dt.Rows.Count > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading materials: " + ex.Message, true);
                pnlMaterials.Visible = false;
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text) || ddlSubject.SelectedValue == "" || ddlType.SelectedValue == "" || !fileUpload.HasFile)
            {
                ShowMessage("Please fill in all required fields and select a file.", true);
                return;
            }

            try
            {
                if (fileUpload.PostedFile.ContentLength > 10 * 1024 * 1024)
                {
                    ShowMessage("File size must be less than 10MB.", true);
                    return;
                }

                string fileExtension = Path.GetExtension(fileUpload.FileName).ToLower();
                string[] allowedExtensions = { ".pdf", ".doc", ".docx", ".ppt", ".pptx", ".xls", ".xlsx", ".jpg", ".jpeg", ".png", ".gif", ".mp4", ".mp3", ".txt" };
                if (Array.IndexOf(allowedExtensions, fileExtension) < 0)
                {
                    ShowMessage("Invalid file type.", true);
                    return;
                }

                string physicalPath = Server.MapPath(uploadFolderPath);
                if (!Directory.Exists(physicalPath))
                    Directory.CreateDirectory(physicalPath);

                string uniqueFileName = Guid.NewGuid().ToString() + fileExtension;
                string filePath = Path.Combine(physicalPath, uniqueFileName);
                fileUpload.SaveAs(filePath);

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = @"INSERT INTO STUDY_MATERIAL (Tutor_ID, Title, Subject, Type, File_Path, Uploaded_Date)
                                     VALUES (@TutorID, @Title, @Subject, @Type, @FilePath, GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@TutorID", Convert.ToInt32(ddlTutors.SelectedValue));
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Subject", ddlSubject.SelectedValue);
                        cmd.Parameters.AddWithValue("@Type", ddlType.SelectedValue);
                        cmd.Parameters.AddWithValue("@FilePath", uploadFolderPath + uniqueFileName);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowMessage("Material uploaded successfully!", false);
                ClearForm();
                LoadStudyMaterials();
            }
            catch (Exception ex)
            {
                ShowMessage("Error uploading file: " + ex.Message, true);
            }
        }

        protected void rptMaterials_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int materialId = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "Download") DownloadMaterial(materialId);
            else if (e.CommandName == "Delete") DeleteMaterial(materialId);
        }

        private void DownloadMaterial(int materialId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT File_Path, Title FROM STUDY_MATERIAL WHERE Material_ID=@MaterialID";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@MaterialID", materialId);
                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.Read())
                        {
                            string filePath = reader["File_Path"].ToString();
                            string title = reader["Title"].ToString();
                            reader.Close();

                            string physicalPath = Server.MapPath(filePath);
                            if (File.Exists(physicalPath))
                            {
                                Response.Clear();
                                Response.ContentType = "application/octet-stream";
                                Response.AppendHeader("Content-Disposition", $"attachment; filename={title}{Path.GetExtension(physicalPath)}");
                                Response.TransmitFile(physicalPath);
                                Response.End();
                            }
                            else ShowMessage("File not found.", true);
                        }
                    }
                }
            }
            catch (Exception ex) { ShowMessage("Error downloading file: " + ex.Message, true); }
        }

        private void DeleteMaterial(int materialId)
        {
            try
            {
                string filePath = "";
                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "SELECT File_Path FROM STUDY_MATERIAL WHERE Material_ID=@MaterialID";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@MaterialID", materialId);
                        conn.Open();
                        filePath = cmd.ExecuteScalar()?.ToString();
                    }
                }

                using (SqlConnection conn = new SqlConnection(constr))
                {
                    string query = "DELETE FROM STUDY_MATERIAL WHERE Material_ID=@MaterialID";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@MaterialID", materialId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                if (!string.IsNullOrEmpty(filePath))
                {
                    string physicalPath = Server.MapPath(filePath);
                    if (File.Exists(physicalPath)) File.Delete(physicalPath);
                }

                ShowMessage("Material deleted successfully!", false);
                LoadStudyMaterials();
            }
            catch (Exception ex) { ShowMessage("Error deleting material: " + ex.Message, true); }
        }

        protected void btnClear_Click(object sender, EventArgs e) => ClearForm();
        private void ClearForm()
        {
            txtTitle.Text = "";
            ddlSubject.SelectedIndex = 0;
            ddlType.SelectedIndex = 0;
            lblFileName.Text = "No file selected";
        }

        private void ShowMessage(string message, bool isError)
        {
            pnlMessage.CssClass = isError ? "status-message status-error" : "status-message status-success";
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }

        protected void btnHome_Click(object sender, EventArgs e) => Response.Redirect("Default.aspx");
    }
}

