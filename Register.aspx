<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Register.aspx.cs" 
    Inherits="NihongoQuest.Register" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .register-page {
            min-height: calc(100vh - 130px);
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #f9f9f9 0%, #fff5f5 100%);
            padding: 40px 20px;
        }
        .register-wrapper {
            display: flex;
            width: 100%;
            max-width: 900px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0,0,0,0.12);
        }
        .register-left {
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
        .register-left .big-char { font-size: 90px; margin-bottom: 20px; line-height: 1; }
        .register-left h2 { font-size: 26px; margin-bottom: 15px; }
        .register-left p { opacity: 0.85; font-size: 14px; line-height: 1.8; margin-bottom: 20px; }
        .feature-list { text-align: left; width: 100%; }
        .feature-list div {
            padding: 8px 0;
            font-size: 14px;
            opacity: 0.9;
            border-bottom: 1px solid rgba(255,255,255,0.15);
        }
        .feature-list div:last-child { border-bottom: none; }
        .register-right {
            flex: 1;
            padding: 50px 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .register-right h3 { font-size: 26px; color: #333; margin-bottom: 8px; }
        .register-right .subtitle { color: #888; font-size: 14px; margin-bottom: 30px; }
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: bold;
            color: #555;
            margin-bottom: 7px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #eee;
            border-radius: 10px;
            font-size: 15px;
            transition: border 0.2s;
        }
        .form-group input:focus { outline: none; border-color: #c0392b; }
        .btn-register {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 5px;
        }
        .btn-register:hover { opacity: 0.9; }
        .error-msg {
            background: #fff5f5;
            border: 1px solid #f5c6cb;
            color: #c0392b;
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .success-msg {
            background: #f0fff4;
            border: 1px solid #c3e6cb;
            color: #27ae60;
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #888;
        }
        .login-link a { color: #c0392b; font-weight: bold; text-decoration: none; }
        .login-link a:hover { text-decoration: underline; }
        @media (max-width: 650px) {
            .register-left { display: none; }
            .register-right { padding: 40px 25px; }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="register-page">
        <div class="register-wrapper">

            <!-- Left Panel -->
            <div class="register-left">
                <div class="big-char">✨</div>
                <h2>Start Learning Japanese!</h2>
                <p>Create your free account and get access to:</p>
                <div class="feature-list">
                    <div>📖 Hiragana & Katakana Lessons</div>
                    <div>✏️ Interactive Quizzes</div>
                    <div>📊 Progress Tracking</div>
                    <div>🎯 JLPT N5 Vocabulary</div>
                    <div>⏸️ Save & Resume Quizzes</div>
                </div>
            </div>

            <!-- Right Panel -->
            <div class="register-right">
                <h3>📝 Create Account</h3>
                <p class="subtitle">Fill in your details to get started</p>

                <asp:Panel ID="pnlError" runat="server" Visible="false">
                    <div class="error-msg">
                        <asp:Label ID="lblError" runat="server" />
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                    <div class="success-msg">
                        <asp:Label ID="lblSuccess" runat="server" />
                    </div>
                </asp:Panel>

                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" placeholder="Choose a username" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtUsername"
                        ErrorMessage="Username is required"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server"
                        TextMode="Email" placeholder="Enter your email" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server"
                        TextMode="Password" placeholder="Min 6 characters" />
                    <asp:RequiredFieldValidator runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Confirm Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server"
                        TextMode="Password" placeholder="Re-enter your password" />
                    <asp:CompareValidator runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ControlToCompare="txtPassword"
                        ErrorMessage="Passwords do not match"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <asp:Button ID="btnRegister" runat="server"
                    Text="Create Account →"
                    CssClass="btn-register"
                    OnClick="btnRegister_Click" />

                <div class="login-link">
                    Already have an account? <a href="Login.aspx">Login here</a>
                </div>
            </div>

        </div>
    </div>
</asp:Content>