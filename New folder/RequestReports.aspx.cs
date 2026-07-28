using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class RequestReports : Page
    {
        // Connection string
        string constr = @"Data Source=LAPTOP-NQQ1R7R1;Initial Catalog=StudentDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTutorsDropdown();

                // Set default dates (current month)
                txtStartDate.Text = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1).ToString("yyyy-MM-dd");
                txtEndDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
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

                    ddlTutor.DataSource = reader;
                    ddlTutor.DataTextField = "FullName";
                    ddlTutor.DataValueField = "Tutor_ID";
                    ddlTutor.DataBind();
                    reader.Close();
                }

                // Ensure "Select Tutor" is the default option
                ddlTutor.Items.Insert(0, new ListItem("-- Select Tutor --", ""));
                ddlTutor.SelectedIndex = 0;
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tutors: " + ex.Message, true);
            }
        }

        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            try
            {
                DateTime startDate = Convert.ToDateTime(txtStartDate.Text);
                DateTime endDate = Convert.ToDateTime(txtEndDate.Text);
                string tutorId = ddlTutor.SelectedValue;
                bool isSummarized = rbSummarized.Checked;

                if (startDate > endDate)
                {
                    ShowMessage("Start date cannot be after end date.", true);
                    return;
                }

                // Display report info
                litReportPeriod.Text = $"{startDate:MMM dd, yyyy} to {endDate:MMM dd, yyyy}";
                litReportType.Text = isSummarized ? "Summarized" : "Detailed";

                if (isSummarized)
                {
                    GenerateSummarizedReport(startDate, endDate, tutorId);
                }
                else
                {
                    GenerateDetailedReport(startDate, endDate, tutorId);
                }

                pnlResults.Visible = true;
            }
            catch (Exception ex)
            {
                ShowMessage("Error generating report: " + ex.Message, true);
                pnlResults.Visible = false;
            }
        }

        private void GenerateSummarizedReport(DateTime startDate, DateTime endDate, string tutorId)
        {
            using (SqlConnection conn = new SqlConnection(constr))
            {
                string query = @"
                    SELECT 
                        t.First_Name + ' ' + t.Last_Name AS TutorName,
                        COUNT(a.Appointment_ID) AS SessionCount,
                        SUM(a.Group_Size) AS TotalStudents,
                        CAST(AVG(CAST(a.Group_Size AS DECIMAL(5,2))) AS DECIMAL(5,1)) AS AverageGroupSize
                    FROM APPOINTMENT a
                    INNER JOIN TUTOR t ON a.Tutor_ID = t.Tutor_ID
                    WHERE a.Appoint_Date BETWEEN @StartDate AND @EndDate
                    AND (@TutorID = '' OR a.Tutor_ID = @TutorID)
                    AND a.Status = 'Accepted'
                    GROUP BY t.Tutor_ID, t.First_Name, t.Last_Name
                    ORDER BY TutorName";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@StartDate", startDate);
                cmd.Parameters.AddWithValue("@EndDate", endDate.AddDays(1).AddSeconds(-1)); // Include all of end date
                cmd.Parameters.AddWithValue("@TutorID", string.IsNullOrEmpty(tutorId) ? DBNull.Value : (object)tutorId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvSummarized.DataSource = dt;
                    gvSummarized.DataBind();
                    pnlSummarized.Visible = true;
                    pnlDetailed.Visible = false;

                    ShowMessage($"Summarized report generated successfully. Found {dt.Rows.Count} tutors.", false);
                }
                else
                {
                    pnlSummarized.Visible = false;
                    pnlDetailed.Visible = false;
                    ShowMessage("No data found for the selected criteria.", false);
                }
            }
        }

        private void GenerateDetailedReport(DateTime startDate, DateTime endDate, string tutorId)
        {
            using (SqlConnection conn = new SqlConnection(constr))
            {
                string query = @"
                                    SELECT 
                                        t.First_Name + ' ' + t.Last_Name AS TutorName,
                                        a.Session_Name AS SessionName,
                                        a.Subject,
                                        s.First_Name + ' ' + s.Last_Name AS StudentName,
                                        a.Group_Size,
                                        a.Appoint_Date AS AppointDate  -- Alias the column here
                                    FROM APPOINTMENT a
                                    INNER JOIN TUTOR t ON a.Tutor_ID = t.Tutor_ID
                                    INNER JOIN STUDENT s ON a.Student_ID = s.Student_ID
                                    WHERE a.Appoint_Date BETWEEN @StartDate AND @EndDate
                                    AND (@TutorID = '' OR a.Tutor_ID = @TutorID)
                                    AND a.Status = 'Accepted'
                                    ORDER BY TutorName, a.Appoint_Date";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@StartDate", startDate);
                cmd.Parameters.AddWithValue("@EndDate", endDate.AddDays(1).AddSeconds(-1)); // Include all of end date
                cmd.Parameters.AddWithValue("@TutorID", string.IsNullOrEmpty(tutorId) ? DBNull.Value : (object)tutorId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvDetailed.DataSource = dt;
                    gvDetailed.DataBind();
                    pnlSummarized.Visible = false;
                    pnlDetailed.Visible = true;

                    ShowMessage($"Detailed report generated successfully. Found {dt.Rows.Count} sessions.", false);
                }
                else
                {
                    pnlSummarized.Visible = false;
                    pnlDetailed.Visible = false;
                    ShowMessage("No data found for the selected criteria.", false);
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