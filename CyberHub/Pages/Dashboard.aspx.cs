using System;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SessionManager.IsUserLoggedIn())
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int? roleId = SessionManager.GetRoleId();

                switch (roleId)
                {
                    case 1: // Admin
                        Response.Redirect("~/Pages/AdminDashboard.aspx");
                        break;
                    case 2: // Member
                        Response.Redirect("~/Pages/MemberDashboard.aspx");
                        break;
                    case 3: // Instructor
                        Response.Redirect("~/Pages/InstructorDashboard.aspx");
                        break;
                    case 4: // Moderator
                        Response.Redirect("~/Pages/ModeratorDashboard.aspx");
                        break;
                    default:
                        Response.Redirect("~/Pages/Login.aspx");
                        break;
                }
            }
        }
    }
}