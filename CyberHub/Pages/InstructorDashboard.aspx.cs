using System;
using System.Web.Security;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class InstructorDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SessionManager.IsUserLoggedIn() || SessionManager.GetRoleId() != 3)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string displayName = SessionManager.GetDisplayName();
                lblWelcome.Text = $"Welcome, {displayName}!";
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            // TODO: Load instructor-specific statistics from database
            lblArticlesCreated.Text = "0";
            lblQuizzesCreated.Text = "0";
            lblTotalStudents.Text = "0";
            lblAvgStudentScore.Text = "0%";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            SessionManager.ClearSession();
            FormsAuthentication.SignOut();
            Response.Redirect("~/Pages/Login.aspx");
        }
    }
}