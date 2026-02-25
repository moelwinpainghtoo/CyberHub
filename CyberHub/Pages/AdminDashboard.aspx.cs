using System;
using System.Web.Security;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!SessionManager.IsUserLoggedIn() || SessionManager.GetRoleId() != 1)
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
            // TODO: Load statistics from database
            lblTotalUsers.Text = "0";
            lblTotalArticles.Text = "0";
            lblTotalQuizzes.Text = "0";
            lblActiveUsers.Text = "0";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            SessionManager.ClearSession();
            FormsAuthentication.SignOut();
            Response.Redirect("~/Pages/Login.aspx");
        }
    }
}