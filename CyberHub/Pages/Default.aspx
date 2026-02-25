<%@ Page Title="Home" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CyberHub.Pages.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section -->
    <section class="hero">
        <h1>Welcome to CyberHub</h1>
        <p>Master cybersecurity through interactive articles, real-world scenarios, and challenging quizzes</p>
        <a href="~/Pages/Login.aspx" class="btn btn-primary btn-lg" runat="server">Get Started</a>
    </section>

    <!-- Features -->
    <div class="container">
        <div class="row g-4 mb-5">
            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">📚 Learn</h5>
                        <p class="card-text">Comprehensive articles covering all cybersecurity topics from basics to advanced.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">🎯 Practice</h5>
                        <p class="card-text">Interactive quizzes to test your knowledge and reinforce learning.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-body text-center">
                        <h5 class="card-title">📊 Track</h5>
                        <p class="card-text">Monitor your progress and see how you improve over time.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>