using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace CyberHub.Pages
{
    public partial class Articles : System.Web.UI.Page
    {
        private const int PageSize = 9;

        private int CurrentPage
        {
            get
            {
                if (ViewState["CurrentPage"] != null)
                    return (int)ViewState["CurrentPage"];
                return 1;
            }
            set
            {
                ViewState["CurrentPage"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadArticles();
            }
        }

        private void LoadCategories()
        {
            try
            {
                string connectionString =
                    ConfigurationManager.ConnectionStrings["CyberHubDB"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    string query = "SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        ddlCategory.DataSource = reader;
                        ddlCategory.DataTextField = "CategoryName";
                        ddlCategory.DataValueField = "CategoryId";
                        ddlCategory.DataBind();
                    }
                }

                ddlCategory.Items.Insert(0,
                    new System.Web.UI.WebControls.ListItem("All Categories", ""));
            }
            catch { }
        }

        private void LoadArticles()
        {
            try
            {
                string connectionString =
                    ConfigurationManager.ConnectionStrings["CyberHubDB"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    string query = @"
                        SELECT a.ArticleId, a.Title, a.Summary, a.ThumbnailPath,
                               a.Difficulty, a.CreatedAt, u.DisplayName as AuthorName
                        FROM Articles a
                        INNER JOIN Users u ON a.CreatedBy = u.UserId
                        WHERE a.IsPublished = 1 AND a.IsDeleted = 0";

                    List<SqlParameter> parameters = new List<SqlParameter>();

                    // Search
                    if (!string.IsNullOrEmpty(txtSearch.Text))
                    {
                        query += " AND (a.Title LIKE @Search OR a.Summary LIKE @Search)";
                        parameters.Add(new SqlParameter("@Search", "%" + txtSearch.Text + "%"));
                    }

                    // Difficulty
                    if (!string.IsNullOrEmpty(ddlDifficulty.SelectedValue))
                    {
                        query += " AND a.Difficulty = @Difficulty";
                        parameters.Add(new SqlParameter("@Difficulty",
                            int.Parse(ddlDifficulty.SelectedValue)));
                    }

                    // Category
                    if (!string.IsNullOrEmpty(ddlCategory.SelectedValue))
                    {
                        query += " AND a.CategoryId = @CategoryId";
                        parameters.Add(new SqlParameter("@CategoryId",
                            int.Parse(ddlCategory.SelectedValue)));
                    }

                    query += " ORDER BY a.CreatedAt DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        foreach (var param in parameters)
                            command.Parameters.Add(param);

                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            if (dt.Rows.Count == 0)
                            {
                                noResults.Visible = true;
                                rptArticles.DataSource = null;
                                rptArticles.DataBind();
                                lblCurrentPage.Text = "";
                                prevPage.Visible = false;
                                nextPage.Visible = false;
                                return;
                            }

                            noResults.Visible = false;

                            int totalPages =
                                (int)Math.Ceiling((double)dt.Rows.Count / PageSize);

                            // Get page from querystring
                            if (int.TryParse(Request.QueryString["page"], out int page)
                                && page > 0)
                                CurrentPage = page;
                            else
                                CurrentPage = 1;

                            if (CurrentPage > totalPages)
                                CurrentPage = totalPages;

                            int startIndex = (CurrentPage - 1) * PageSize;

                            var pagedData = dt.AsEnumerable()
                                              .Skip(startIndex)
                                              .Take(PageSize);

                            if (pagedData.Any())
                                rptArticles.DataSource = pagedData.CopyToDataTable();
                            else
                                rptArticles.DataSource = null;

                            rptArticles.DataBind();

                            // Pagination UI
                            lblCurrentPage.Text = $"{CurrentPage} of {totalPages}";
                            prevPage.Visible = CurrentPage > 1;
                            nextPage.Visible = CurrentPage < totalPages;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // TODO: log error properly
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Articles.aspx?page=1");
        }

        protected void ddlDifficulty_SelectedIndexChanged(object sender, EventArgs e)
        {
            Response.Redirect("Articles.aspx?page=1");
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            Response.Redirect("Articles.aspx?page=1");
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            Response.Redirect($"Articles.aspx?page={CurrentPage - 1}");
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            Response.Redirect($"Articles.aspx?page={CurrentPage + 1}");
        }

        public string GetDifficultyLabel(int difficulty)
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