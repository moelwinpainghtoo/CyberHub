<%@ Page Title="Sign Up" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="CyberHub.Pages.Signup" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="row justify-content-center mt-5">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-body p-5">
                        <h2 class="card-title text-center mb-4">Create Your Account</h2>

                        <!-- Success Message -->
                        <asp:Label ID="lblSuccess" runat="server" CssClass="alert alert-success d-none" role="alert"></asp:Label>

                        <!-- Error Message -->
                        <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-none" role="alert"></asp:Label>

                        <!-- Signup Form -->
                        <div class="mb-3">
                            <label for="txtUsername" class="form-label">Username</label>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control form-control-lg" Placeholder="Choose a username"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" CssClass="text-danger" ErrorMessage="Username is required" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revUsername" runat="server" ControlToValidate="txtUsername" CssClass="text-danger" ValidationExpression="^[a-zA-Z0-9_]{3,20}$" ErrorMessage="Username must be 3-20 characters (letters, numbers, underscore only)" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>

                        <div class="mb-3">
                            <label for="txtDisplayName" class="form-label">Display Name</label>
                            <asp:TextBox ID="txtDisplayName" runat="server" CssClass="form-control form-control-lg" Placeholder="Enter your full name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDisplayName" runat="server" ControlToValidate="txtDisplayName" CssClass="text-danger" ErrorMessage="Display name is required" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="mb-3">
                            <label for="txtEmail" class="form-label">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control form-control-lg" Placeholder="Enter your email" TextMode="Email"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" CssClass="text-danger" ErrorMessage="Email is required" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" CssClass="text-danger" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Invalid email format" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>

                        <div class="mb-3">
                            <label for="txtPassword" class="form-label">Password</label>
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control form-control-lg" Placeholder="Create a strong password" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" CssClass="text-danger" ErrorMessage="Password is required" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword" CssClass="text-danger" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$" ErrorMessage="Password must be at least 8 characters with uppercase, lowercase, number, and special character" Display="Dynamic"></asp:RegularExpressionValidator>
                            <small class="form-text text-muted">At least 8 characters, 1 uppercase, 1 lowercase, 1 number, 1 special character</small>
                        </div>

                        <div class="mb-4">
                            <label for="txtConfirmPassword" class="form-label">Confirm Password</label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control form-control-lg" Placeholder="Confirm your password" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" CssClass="text-danger" ErrorMessage="Confirm password is required" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" CssClass="text-danger" ErrorMessage="Passwords do not match" Display="Dynamic"></asp:CompareValidator>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnSignup" runat="server" CssClass="btn btn-primary btn-lg" Text="Sign Up" OnClick="btnSignup_Click" />
                        </div>

                        <div class="text-center mt-3">
                            <p class="mb-0">Already have an account? <asp:HyperLink NavigateUrl="~/Pages/Login.aspx" runat="server">Login here</asp:HyperLink></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
