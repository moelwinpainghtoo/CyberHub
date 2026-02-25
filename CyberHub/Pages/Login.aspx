<%@ Page Title="Login" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CyberHub.Pages.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="row justify-content-center mt-5">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-body p-5">
                        <h2 class="card-title text-center mb-4">Login to CyberHub</h2>

                        <!-- Error Message -->
                        <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-none" role="alert"></asp:Label>

                        <!-- Login Form -->
                        <div class="mb-3">
                            <label for="txtUsername" class="form-label">Username</label>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control form-control-lg" Placeholder="Enter your username"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" CssClass="text-danger" ErrorMessage="Username is required" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="mb-4">
                            <label for="txtPassword" class="form-label">Password</label>
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control form-control-lg" Placeholder="Enter your password" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" CssClass="text-danger" ErrorMessage="Password is required" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary btn-lg" Text="Login" OnClick="btnLogin_Click" />
                        </div>

                        <div class="text-center mt-3">
                            <p class="mb-0">Don't have an account? <a href="~/Pages/Signup.aspx" runat="server">Sign up here</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>