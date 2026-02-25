<%@ Page Title="Instructor Dashboard" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="InstructorDashboard.aspx.cs" Inherits="CyberHub.Pages.InstructorDashboard" %>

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

        <!-- Instructor Dashboard Content -->
        <div class="row g-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Articles Created</h5>
                        <h2><asp:Label ID="lblArticlesCreated" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Quizzes Created</h5>
                        <h2><asp:Label ID="lblQuizzesCreated" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Students</h5>
                        <h2><asp:Label ID="lblTotalStudents" runat="server">0</asp:Label></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Avg Student Score</h5>
                        <h2><asp:Label ID="lblAvgStudentScore" runat="server">0%</asp:Label></h2>
                    </div>
                </div>
            </div>
        </div>

        <hr class="my-5" />

        <!-- Instructor Actions -->
        <div class="row mt-4">
            <div class="col-md-12">
                <h3>Instructor Functions</h3>
                <div class="list-group">
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/CreateArticle.aspx" runat="server">✍️ Create Article</asp:HyperLink>
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/CreateQuiz.aspx" runat="server">❓ Create Quiz</asp:HyperLink>
                    <asp:HyperLink class="list-group-item list-group-item-action" NavigateUrl="~/Pages/ViewStudentProgress.aspx" runat="server">📊 View Student Progress</asp:HyperLink>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
