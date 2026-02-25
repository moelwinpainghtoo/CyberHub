using System;
using System.Web.Security;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class MemberDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SessionManager.IsUserLoggedIn() || SessionManager.GetRoleId() != 2)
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
            // TODO: Load member-specific statistics from database
            lblArticlesRead.Text = "0";
            lblQuizzesCompleted.Text = "0";
            lblAverageScore.Text = "0%";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            SessionManager.ClearSession();
            FormsAuthentication.SignOut();
            Response.Redirect("~/Pages/Login.aspx");
        }
    }
}