using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Diagnostics;
using CyberHub.Utilities;

namespace CyberHub.Pages
{
    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (SessionManager.IsUserLoggedIn())
                {
                    Response.Redirect("~/Pages/Dashboard.aspx");
                }
            }
        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string username = txtUsername.Text.Trim();
            string displayName = txtDisplayName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (RegisterUser(username, displayName, email, password))
            {
                lblSuccess.Text = "Account created successfully! Redirecting to login...";
                lblSuccess.CssClass = "alert alert-success";
                System.Threading.Thread.Sleep(2000);
                Response.Redirect("~/Pages/Login.aspx");
            }
        }

        private bool RegisterUser(string username, string displayName, string email, string password)
        {
            try
            {
                var connectionStringSettings = ConfigurationManager.ConnectionStrings["CyberHubDB"];

                if (connectionStringSettings == null)
                {
                    lblError.Text = "Configuration error. Please contact support.";
                    lblError.CssClass = "alert alert-danger";
                    return false;
                }

                string connectionString = connectionStringSettings.ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // Check if username already exists
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Username = @Username";
                    using (SqlCommand checkCommand = new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue("@Username", username);
                        int userCount = (int)checkCommand.ExecuteScalar();

                        if (userCount > 0)
                        {
                            lblError.Text = "Username already exists. Please choose a different username.";
                            lblError.CssClass = "alert alert-danger";
                            return false;
                        }
                    }

                    // Check if email already exists
                    string checkEmailQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    using (SqlCommand checkEmailCommand = new SqlCommand(checkEmailQuery, connection))
                    {
                        checkEmailCommand.Parameters.AddWithValue("@Email", email);
                        int emailCount = (int)checkEmailCommand.ExecuteScalar();

                        if (emailCount > 0)
                        {
                            lblError.Text = "Email already registered. Please use a different email or login.";
                            lblError.CssClass = "alert alert-danger";
                            return false;
                        }
                    }

                    // Get Member Role ID from database
                    int memberRoleId = GetMemberRoleId(connection);
                    if (memberRoleId == -1)
                    {
                        lblError.Text = "System configuration error. Please contact support.";
                        lblError.CssClass = "alert alert-danger";
                        return false;
                    }

                    // Hash the password
                    string passwordHash = PasswordHelper.HashPassword(password);

                    // Insert new member user
                    string insertQuery = "INSERT INTO Users (Username, DisplayName, Email, PasswordHash, RoleId) VALUES (@Username, @DisplayName, @Email, @PasswordHash, @RoleId)";

                    using (SqlCommand insertCommand = new SqlCommand(insertQuery, connection))
                    {
                        insertCommand.Parameters.AddWithValue("@Username", username);
                        insertCommand.Parameters.AddWithValue("@DisplayName", displayName);
                        insertCommand.Parameters.AddWithValue("@Email", email);
                        insertCommand.Parameters.AddWithValue("@PasswordHash", passwordHash);
                        insertCommand.Parameters.AddWithValue("@RoleId", memberRoleId);

                        insertCommand.ExecuteNonQuery();
                        return true;
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                Debug.WriteLine($"SQL Error: {sqlEx.Message}");
                Debug.WriteLine($"SQL Number: {sqlEx.Number}");
                Debug.WriteLine($"SQL State: {sqlEx.State}");
                Debug.WriteLine($"Stack Trace: {sqlEx.StackTrace}");
                
                lblError.Text = $"Database error: {sqlEx.Message}";
                lblError.CssClass = "alert alert-danger";
                return false;
            }
            catch (Exception ex)
            {
                Debug.WriteLine($"General Error: {ex.Message}");
                Debug.WriteLine($"Stack Trace: {ex.StackTrace}");
                
                lblError.Text = "An error occurred during registration. Please try again later.";
                lblError.CssClass = "alert alert-danger";
                return false;
            }
        }

        private int GetMemberRoleId(SqlConnection connection)
        {
            try
            {
                string query = "SELECT RoleId FROM Roles WHERE RoleName = 'Member'";
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    object result = command.ExecuteScalar();
                    if (result != null && int.TryParse(result.ToString(), out int roleId))
                    {
                        return roleId;
                    }
                }
            }
            catch (Exception ex)
            {
                Debug.WriteLine($"Role lookup error: {ex.Message}");
            }

            // Fallback to default Member role ID if not found
            return 2;
        }
    }
}