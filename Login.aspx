<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Login.aspx.cs" 
    Inherits="NihongoQuest.Login" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .login-page {
            min-height: calc(100vh - 130px);
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #f9f9f9 0%, #fff5f5 100%);
            padding: 40px 20px;
        }
        .login-wrapper {
            display: flex;
            width: 100%;
            max-width: 900px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0,0,0,0.12);
        }
        .login-left {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 60px 40px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        .login-left .big-char {
            font-size: 100px;
            margin-bottom: 20px;
            line-height: 1;
        }
        .login-left h2 {
            font-size: 28px;
            margin-bottom: 15px;
        }
        .login-left p {
            opacity: 0.85;
            font-size: 15px;
            line-height: 1.7;
            margin-bottom: 25px;
        }
        .chars-row {
            display: flex;
            gap: 15px;
            font-size: 28px;
            opacity: 0.7;
        }
        .login-right {
            flex: 1;
            padding: 60px 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .login-right h3 {
            font-size: 26px;
            color: #333;
            margin-bottom: 8px;
        }
        .login-right .subtitle {
            color: #888;
            font-size: 14px;
            margin-bottom: 35px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: bold;
            color: #555;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .form-group input {
            width: 100%;
            padding: 13px 16px;
            border: 2px solid #eee;
            border-radius: 10px;
            font-size: 15px;
            transition: border 0.2s;
        }
        .form-group input:focus {
            outline: none;
            border-color: #c0392b;
        }
        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn-login:hover { opacity: 0.9; }
        .error-msg {
            background: #fff5f5;
            border: 1px solid #f5c6cb;
            color: #c0392b;
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
        }
        .register-link {
            text-align: center;
            margin-top: 25px;
            font-size: 14px;
            color: #888;
        }
        .register-link a {
            color: #c0392b;
            font-weight: bold;
            text-decoration: none;
        }
        .register-link a:hover { text-decoration: underline; }
        @media (max-width: 650px) {
            .login-left { display: none; }
            .login-right { padding: 40px 25px; }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-page">
        <div class="login-wrapper">

            <!-- Left Panel -->
            <div class="login-left">
                <div class="big-char">🎌</div>
                <h2>Welcome Back!</h2>
                <p>Continue your Japanese learning journey. Log in to access your lessons, quizzes and progress.</p>
                <div class="chars-row">
                    <span>あ</span>
                    <span>い</span>
                    <span>う</span>
                    <span>え</span>
                    <span>お</span>
                </div>
            </div>

            <!-- Right Panel -->
            <div class="login-right">
                <h3>👋 Sign In</h3>
                <p class="subtitle">Enter your credentials to continue</p>

                <asp:Panel ID="pnlError" runat="server" Visible="false">
                    <div class="error-msg">
                        <asp:Label ID="lblError" runat="server" />
                    </div>
                </asp:Panel>

                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter your username" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtUsername"
                        ErrorMessage="Username is required"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server"
                        TextMode="Password" placeholder="Enter your password" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <asp:Button ID="btnLogin" runat="server"
                    Text="Login →"
                    CssClass="btn-login"
                    OnClick="btnLogin_Click" />

                <div class="register-link">
                    Don't have an account? <a href="Register.aspx">Register here</a>
                </div>
            </div>

        </div>
    </div>
</asp:Content>