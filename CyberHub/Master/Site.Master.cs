using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;
using CyberHub.Utilities;

namespace CyberHub
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bool isLoggedIn = SessionManager.IsUserLoggedIn();

                // Show/Hide navigation based on login status
                dashboardNav.Visible = isLoggedIn;
                loginNav.Visible = !isLoggedIn;
                signupNav.Visible = !isLoggedIn;
                logoutNav.Visible = isLoggedIn;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            SessionManager.ClearSession();
            FormsAuthentication.SignOut();
            Response.Redirect("~/Pages/Login.aspx");
        }
    }
}