using System;
using System.Web.UI;

namespace LearnFinityCircle
{
    public partial class HelpFAQContact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnBackToDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}

