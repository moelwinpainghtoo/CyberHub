<%@ Page Title="Articles" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Articles.aspx.cs" Inherits="CyberHub.Pages.Articles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <h1 class="mb-4">Cybersecurity Articles</h1>

        <!-- Search and Filter -->
        <div class="row mb-4">
            <div class="col-md-4">
                <div class="input-group">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" Placeholder="Search articles..."></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Search" OnClick="btnSearch_Click" />
                </div>
            </div>
            <div class="col-md-4">
                <asp:DropDownList ID="ddlDifficulty" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlDifficulty_SelectedIndexChanged">
                    <asp:ListItem Value="">All Difficulty Levels</asp:ListItem>
                    <asp:ListItem Value="1">Beginner</asp:ListItem>
                    <asp:ListItem Value="2">Intermediate</asp:ListItem>
                    <asp:ListItem Value="3">Advanced</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-4">
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged"></asp:DropDownList>
            </div>
        </div>

        <!-- Articles Grid -->
        <div class="row g-4">
            <asp:Repeater ID="rptArticles" runat="server">
                <ItemTemplate>
                    <div class="col-md-6 col-lg-4">
                        <div class="card h-100 shadow-sm">
                            <img src="<%# Eval("ThumbnailPath") %>" class="card-img-top" alt="<%# Eval("Title") %>" style="height: 200px; object-fit: cover;">
                            <div class="card-body">
                                <h5 class="card-title"><%# Eval("Title") %></h5>
                                <p class="card-text"><%# Eval("Summary") %></p>
                                <div class="mb-2">
                                    <span class="badge bg-info">
                                        <%# GetDifficultyLabel(Convert.ToInt32(Eval("Difficulty"))) %>
                                    </span>
                                </div>
                                <small class="text-muted">
                                    By <%# Eval("AuthorName") %> • <%# ((DateTime)Eval("CreatedAt")).ToString("MMM dd, yyyy") %>
                                </small>
                            </div>
                            <div class="card-footer bg-white">
                                <asp:HyperLink NavigateUrl='<%# "~/Pages/ArticleDetail.aspx?id=" + Eval("ArticleId") %>' CssClass="btn btn-sm btn-primary" runat="server">Read More</asp:HyperLink>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- No Results -->
        <div class="alert alert-info mt-4" id="noResults" runat="server" visible="false">
            No articles found. Try adjusting your search criteria.
        </div>

        <!-- Pagination -->
        <nav class="mt-5" aria-label="Page navigation">
            <ul class="pagination justify-content-center">
                <li class="page-item" id="prevPage" runat="server">
                    <asp:LinkButton ID="btnPrev" runat="server" CssClass="page-link" OnClick="btnPrev_Click">Previous</asp:LinkButton>
                </li>
                <li class="page-item active" id="liCurrentPage" runat="server">
                    <span class="page-link"><asp:Label ID="lblCurrentPage" runat="server"></asp:Label></span>
                </li>
                <li class="page-item" id="nextPage" runat="server">
                    <asp:LinkButton ID="btnNext" runat="server" CssClass="page-link" OnClick="btnNext_Click">Next</asp:LinkButton>
                </li>
            </ul>
        </nav>
    </div>
</asp:Content>
