using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Security;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (User.Identity.IsAuthenticated)
                {
                    Response.Redirect("~/Pages/Dashboard.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            var userInfo = ValidateUser(username, password);
            if (userInfo != null)
            {
                SessionManager.SetUserSession(userInfo.UserId, userInfo.Username, userInfo.DisplayName, userInfo.RoleId);
                FormsAuthentication.SetAuthCookie(username, false);
                Response.Redirect("~/Pages/Dashboard.aspx");
            }
            else
            {
                lblError.Text = "Invalid username or password.";
                lblError.CssClass = "alert alert-danger";
                txtPassword.Text = string.Empty;
            }
        }

        private UserInfo ValidateUser(string username, string password)
        {
            try
            {
                var connectionStringSettings = ConfigurationManager.ConnectionStrings["CyberHubDB"];

                if (connectionStringSettings == null)
                {
                    lblError.Text = "Configuration error. Please contact support.";
                    lblError.CssClass = "alert alert-danger";
                    return null;
                }

                string connectionString = connectionStringSettings.ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    string query = "SELECT UserId, Username, DisplayName, RoleId, PasswordHash FROM Users WHERE Username = @Username";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Username", username);

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string storedHash = reader["PasswordHash"].ToString().Trim();
                                
                                if (PasswordHelper.VerifyPassword(password, storedHash))
                                {
                                    return new UserInfo
                                    {
                                        UserId = (int)reader["UserId"],
                                        Username = (string)reader["Username"],
                                        DisplayName = (string)reader["DisplayName"],
                                        RoleId = (int)reader["RoleId"]
                                    };
                                }
                            }
                        }
                    }
                }

                return null;
            }
            catch (SqlException sqlEx)
            {
                lblError.Text = "A database error occurred. Please try again later.";
                lblError.CssClass = "alert alert-danger";
                return null;
            }
            catch (Exception ex)
            {
                lblError.Text = "An error occurred during login. Please try again later.";
                lblError.CssClass = "alert alert-danger";
                return null;
            }
        }

        private class UserInfo
        {
            public int UserId { get; set; }
            public string Username { get; set; }
            public string DisplayName { get; set; }
            public int RoleId { get; set; }
        }
    }
}