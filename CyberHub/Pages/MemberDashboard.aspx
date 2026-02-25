<%@ Page Title="Member Dashboard" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="MemberDashboard.aspx.cs" Inherits="CyberHub.Pages.MemberDashboard" %>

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

        <!-- Member Dashboard Content -->
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Articles Read</h5>
                        <h2><asp:Label ID="lblArticlesRead" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Quizzes Completed</h5>
                        <h2><asp:Label ID="lblQuizzesCompleted" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Average Score</h5>
                        <h2><asp:Label ID="lblAverageScore" runat="server">0%</asp:Label></h2>
                    </div>
                </div>
            </div>
        </div>

        <hr class="my-5" />

        <!-- Member Actions -->
        <div class="row mt-4">
            <div class="col-md-12">
                <h3>My Learning</h3>
                <div class="list-group">
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/Articles.aspx" runat="server">📚 Browse Articles</asp:HyperLink>
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/Quizzes.aspx" runat="server">📝 Take Quizzes</asp:HyperLink>
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/MyProgress.aspx" runat="server">📊 View My Progress</asp:HyperLink>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
