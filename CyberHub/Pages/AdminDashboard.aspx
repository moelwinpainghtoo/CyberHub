<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="CyberHub.Pages.AdminDashboard" %>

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

        <!-- Admin Dashboard Content -->
        <div class="row g-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Users</h5>
                        <h2><asp:Label ID="lblTotalUsers" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Articles</h5>
                        <h2><asp:Label ID="lblTotalArticles" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Quizzes</h5>
                        <h2><asp:Label ID="lblTotalQuizzes" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Active Users</h5>
                        <h2><asp:Label ID="lblActiveUsers" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
        </div>

        <hr class="my-5" />

        <!-- Admin Actions -->
        <div class="row mt-4">
            <div class="col-md-12">
                <h3>Admin Functions</h3>
                <div class="list-group">
                    <a href="~/Pages/ManageUsers.aspx" class="list-group-item list-group-item-action" runat="server">👥 Manage Users</a>
                    <a href="~/Pages/ManageArticles.aspx" class="list-group-item list-group-item-action" runat="server">📚 Manage Articles</a>
                    <a href="~/Pages/ManageQuizzes.aspx" class="list-group-item list-group-item-action" runat="server">📝 Manage Quizzes</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
