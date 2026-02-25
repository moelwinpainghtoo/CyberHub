<%@ Page Title="Moderator Dashboard" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="ModeratorDashboard.aspx.cs" Inherits="CyberHub.Pages.ModeratorDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row mb-4">
            <div class="col-md-8">
                <h1><asp:Label ID="lblWelcome" runat="server"></asp:Label></h1>
            </div>
            <div class="col-md-4 text-end">
                <asp:Button ID="btnLogout" runat="server" CssClass="btn btn-danger" Text="Logout" OnClick="btnLogout_Click" />
            </div>
        </div>

        <!-- Moderator Dashboard Content -->
        <div class="row g-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Pending Reviews</h5>
                        <h2><asp:Label ID="lblPendingReviews" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Articles Reviewed</h5>
                        <h2><asp:Label ID="lblArticlesReviewed" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Quizzes Reviewed</h5>
                        <h2><asp:Label ID="lblQuizzesReviewed" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Flagged Content</h5>
                        <h2><asp:Label ID="lblFlaggedContent" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
        </div>

        <hr class="my-5" />

        <!-- Moderator Actions -->
        <div class="row mt-4">
            <div class="col-md-12">
                <h3>Moderation Functions</h3>
                <div class="list-group">
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/ReviewContent.aspx" runat="server">🔍 Review Pending Content</asp:HyperLink>
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/ViewReports.aspx" runat="server">⚠️ View Flagged Content</asp:HyperLink>
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/ModerationLogs.aspx" runat="server">📋 Moderation Logs</asp:HyperLink>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
