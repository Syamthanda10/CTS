using System;
using System.Web.UI;

namespace LearnFinityCircle
{
    public partial class HelpUserGuide : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Nothing special on page load, content is static
        }

        protected void btnBackToDashboard_Click(object sender, EventArgs e)
        {
            // Redirect back to the homepage/dashboard
            Response.Redirect("Default.aspx");
        }
    }
}
