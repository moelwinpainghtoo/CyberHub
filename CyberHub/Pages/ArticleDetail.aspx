<%@ Page Title="Article" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="ArticleDetail.aspx.cs" Inherits="CyberHub.Pages.ArticleDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row">
            <div class="col-lg-8">
                <!-- Article Header -->
                <asp:Panel ID="pnlArticle" runat="server">
                    <h1><asp:Label ID="lblTitle" runat="server"></asp:Label></h1>
                    
                    <div class="mb-3 text-muted">
                        <small>
                            By <asp:Label ID="lblAuthor" runat="server"></asp:Label> • 
                            <asp:Label ID="lblDate" runat="server"></asp:Label> •
                            <asp:Label ID="lblDifficulty" runat="server"></asp:Label>
                        </small>
                    </div>

                    <img src="" id="imgThumbnail" runat="server" class="img-fluid mb-4" alt="" />

                    <!-- Video Section -->
                    <div id="videoSection" runat="server" visible="false" class="mb-4">
                        <div class="ratio ratio-16x9">
                            <iframe id="videoFrame" runat="server" allowFullScreen=""></iframe>
                        </div>
                    </div>

                    <!-- Article Content -->
                    <div class="article-content mb-5">
                        <asp:Label ID="lblContent" runat="server"></asp:Label>
                    </div>

                    <!-- Action Buttons -->
                    <div class="mb-4">
                        <asp:HyperLink NavigateUrl="~/Pages/Articles.aspx" CssClass="btn btn-secondary" runat="server">← Back to Articles</asp:HyperLink>
                    </div>
                </asp:Panel>

                <!-- Article Not Found -->
                <div class="alert alert-warning" id="noArticle" runat="server" visible="false">
                    Article not found.
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title mb-0">More Articles</h5>
                    </div>
                    <div class="card-body">
                        <asp:Repeater ID="rptRelatedArticles" runat="server">
                            <ItemTemplate>
                                <div class="mb-3 pb-3 border-bottom">
                                    <h6>
                                        <asp:HyperLink NavigateUrl='<%# "~/Pages/ArticleDetail.aspx?id=" + Eval("ArticleId") %>' runat="server">
                                            <%# Eval("Title") %>
                                        </asp:HyperLink>
                                    </h6>
                                    <small class="text-muted"><%# ((DateTime)Eval("CreatedAt")).ToString("MMM dd, yyyy") %></small>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        .article-content {
            line-height: 1.8;
            font-size: 1.1rem;
        }
    </style>
</asp:Content>
