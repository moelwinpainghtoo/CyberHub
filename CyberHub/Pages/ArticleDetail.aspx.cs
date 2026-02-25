using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CyberHub.Pages
{
    public partial class ArticleDetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadArticle();
                LoadRelatedArticles();
            }
        }

        private void LoadArticle()
        {
            try
            {
                if (!int.TryParse(Request.QueryString["id"], out int articleId))
                {
                    ShowNotFound();
                    return;
                }

                string connectionString = ConfigurationManager.ConnectionStrings["CyberHubDB"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    string query = @"
                        SELECT a.ArticleId, a.Title, a.Summary, a.ContentHtml, 
                               a.ThumbnailPath, a.VideoUrl, a.Difficulty, 
                               a.CreatedAt, u.DisplayName as AuthorName
                        FROM Articles a
                        INNER JOIN Users u ON a.CreatedBy = u.UserId
                        WHERE a.ArticleId = @ArticleId AND a.IsPublished = 1 AND a.IsDeleted = 0";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ArticleId", articleId);
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblTitle.Text = reader["Title"].ToString();
                                lblAuthor.Text = reader["AuthorName"].ToString();
                                lblDate.Text = ((DateTime)reader["CreatedAt"]).ToString("MMMM dd, yyyy");
                                lblDifficulty.Text = GetDifficultyLabel((int)reader["Difficulty"]);
                                lblContent.Text = reader["ContentHtml"].ToString();

                                // Set thumbnail
                                string thumbnailPath = reader["ThumbnailPath"].ToString();
                                if (!string.IsNullOrEmpty(thumbnailPath))
                                {
                                    imgThumbnail.Src = ResolveUrl(thumbnailPath);
                                }

                                // Set video if available
                                string videoUrl = reader["VideoUrl"].ToString();
                                if (!string.IsNullOrEmpty(videoUrl))
                                {
                                    videoSection.Visible = true;
                                    videoFrame.Src = videoUrl;
                                }

                                pnlArticle.Visible = true;
                                noArticle.Visible = false;
                            }
                            else
                            {
                                ShowNotFound();
                            }
                        }
                    }
                }
            }
            catch
            {
                ShowNotFound();
            }
        }

        private void LoadRelatedArticles()
        {
            try
            {
                if (!int.TryParse(Request.QueryString["id"], out int articleId))
                    return;

                string connectionString = ConfigurationManager.ConnectionStrings["CyberHubDB"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    string query = @"
                        SELECT TOP 5 ArticleId, Title, CreatedAt
                        FROM Articles
                        WHERE IsPublished = 1 AND IsDeleted = 0 AND ArticleId != @ArticleId
                        ORDER BY CreatedAt DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ArticleId", articleId);
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);
                            rptRelatedArticles.DataSource = dt;
                            rptRelatedArticles.DataBind();
                        }
                    }
                }
            }
            catch { }
        }

        private void ShowNotFound()
        {
            pnlArticle.Visible = false;
            noArticle.Visible = true;
        }

        private string GetDifficultyLabel(int difficulty)
        {
            switch (difficulty)
            {
                case 1: return "Beginner";
                case 2: return "Intermediate";
                case 3: return "Advanced";
                default: return "Unknown";
            }
        }
    }
}