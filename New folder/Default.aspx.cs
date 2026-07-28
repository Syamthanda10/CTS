using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnFinityCircle
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
            }
        }

        protected void Menu1_MenuItemClick(object sender, MenuEventArgs e)
        {
            switch (e.Item.Value)
            {
                case "StudentMaintenanceForm":
                    Response.Redirect("StudentMaintenanceForm.aspx");
                    break;
                case "StudyMaterial":
                    Response.Redirect("StudyMaterial.aspx");
                    break;
                case "BookAppointment":
                    Response.Redirect("BookAppointment.aspx");
                    break;
                case "Register":
                    Response.Redirect("Register.aspx");
                    break;
                case "AcceptOrDeclineAppointments":
                    Response.Redirect("AcceptOrDeclineAppointments.aspx");
                    break;
                case "StudyMaterialMaintenance":
                    Response.Redirect("StudyMaterialMaintenance.aspx");
                    break;
                case "DeleteTutor":
                    Response.Redirect("DeleteTutor.aspx");
                    break;
                case "RequestReports":
                    Response.Redirect("RequestReports.aspx");
                    break;
                case "AppointmentStatus":
                    Response.Redirect("AppointmentStatus.aspx");
                    break;
                case "Attendence":
                    Response.Redirect("Attendence.aspx");
                    break;

                case "HelpUserGuide":
                    Response.Redirect("HelpUserGuide.aspx");
                    break;

                case "HelpFAQContact":
                    Response.Redirect("HelpFAQContact.aspx");
                    break;


                    // Add other cases here for other pages if needed
            }
        }
    }
}