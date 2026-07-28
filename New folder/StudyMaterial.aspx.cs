using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class StudyMaterial : System.Web.UI.Page
    {
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlMaterials.Visible = false;
                lblNoMaterials.Visible = true;
            }
        }

        protected void FilterMaterials(object sender, CommandEventArgs e)
        {
            string subject = e.CommandArgument.ToString();
            LoadMaterials(subject);
        }

        private void LoadMaterials(string subject = "")
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();
                string query = "SELECT Material_ID, Title, Subject, File_Path, Uploaded_Date FROM STUDY_MATERIAL";
                if (!string.IsNullOrEmpty(subject))
                    query += " WHERE Subject=@Subject";
                query += " ORDER BY Uploaded_Date DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(subject))
                        cmd.Parameters.AddWithValue("@Subject", subject);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);
                }
            }

            if (dt.Rows.Count > 0)
            {
                rptMaterials.DataSource = dt;
                rptMaterials.DataBind();
                pnlMaterials.Visible = true;
                lblNoMaterials.Visible = false;
            }
            else
            {
                pnlMaterials.Visible = false;
                lblNoMaterials.Visible = true;
            }
        }

        protected void rptMaterials_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Download")
            {
                int materialId = Convert.ToInt32(e.CommandArgument);
                DownloadMaterial(materialId);
            }
        }

        private void DownloadMaterial(int materialId)
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                string query = "SELECT File_Path, Title FROM STUDY_MATERIAL WHERE Material_ID=@MaterialID";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@MaterialID", materialId);
                    con.Open();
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
                    }
                }
            }
        }

        protected void btnBackToDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx"); // Change "Dashboard.aspx" to the actual dashboard page
        }

    }
}

