using System;
using System.Web.Security;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class ModeratorDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SessionManager.IsUserLoggedIn() || SessionManager.GetRoleId() != 4)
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
            // TODO: Load moderator-specific statistics from database
            lblPendingReviews.Text = "0";
            lblArticlesReviewed.Text = "0";
            lblQuizzesReviewed.Text = "0";
            lblFlaggedContent.Text = "0";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            SessionManager.ClearSession();
            FormsAuthentication.SignOut();
            Response.Redirect("~/Pages/Login.aspx");
        }
    }
}