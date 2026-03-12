<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Profile.aspx.cs" 
    Inherits="NihongoQuest.Member.Profile" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-page {
            background: #f7f7f7;
            min-height: calc(100vh - 130px);
            padding-bottom: 50px;
        }
        .profile-hero {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 50px 40px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        .profile-hero::before {
            content: "⛩️";
            position: absolute;
            font-size: 160px;
            right: 60px; top: -20px;
            opacity: 0.08;
        }
        .profile-hero::after {
            content: "🌸";
            position: absolute;
            font-size: 120px;
            left: 60px; top: -10px;
            opacity: 0.08;
        }
        .profile-avatar-wrap {
            position: relative;
            display: inline-block;
            margin-bottom: 15px;
        }
        .profile-avatar-img {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid rgba(255,255,255,0.5);
            display: block;
        }
        .profile-avatar-default {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: rgba(255,255,255,0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            border: 4px solid rgba(255,255,255,0.4);
            margin: 0 auto;
        }
        .profile-hero h2 { font-size: 26px; margin-bottom: 6px; position: relative; }
        .hero-email { opacity: 0.85; font-size: 15px; position: relative; margin-bottom: 5px; }
        .hero-joined { opacity: 0.65; font-size: 13px; position: relative; }
        .profile-container {
            max-width: 620px;
            margin: 0 auto;
            padding: 35px 20px;
        }
        .form-card {
            background: white;
            border-radius: 14px;
            padding: 35px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            margin-bottom: 22px;
        }
        .form-card h3 {
            font-size: 17px;
            color: #333;
            margin-bottom: 22px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f0f0;
        }
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            margin-bottom: 7px;
            font-weight: bold;
            color: #555;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .form-group input[type="text"],
        .form-group input[type="email"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #eee;
            border-radius: 10px;
            font-size: 15px;
            box-sizing: border-box;
            transition: border 0.2s;
        }
        .form-group input:focus { outline: none; border-color: #c0392b; }
        .hint { font-size: 12px; color: #aaa; margin-top: 5px; }
        /* Avatar upload */
        .avatar-upload-area {
            border: 2px dashed #ddd;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            background: #fafafa;
            transition: border 0.2s;
        }
        .avatar-upload-area:hover { border-color: #c0392b; }
        .avatar-preview {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #c0392b;
            margin-bottom: 12px;
        }
        .avatar-preview-default {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            margin: 0 auto 12px;
        }
        .btn-save {
            width: 100%;
            padding: 13px;
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(192,57,43,0.25);
        }
        .btn-save:hover { opacity: 0.9; }
        .btn-back {
            display: block;
            text-align: center;
            margin-top: 5px;
            color: #888;
            text-decoration: none;
            font-size: 14px;
            padding: 10px;
        }
        .btn-back:hover { color: #c0392b; }
        .success-msg {
            background: #d4edda; color: #155724;
            padding: 12px 15px; border-radius: 10px;
            margin-bottom: 18px; text-align: center; font-size: 14px;
        }
        .error-msg {
            background: #f8d7da; color: #721c24;
            padding: 12px 15px; border-radius: 10px;
            margin-bottom: 18px; text-align: center; font-size: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<div class="profile-page">

    <!-- Hero -->
    <div class="profile-hero">
        <div class="profile-avatar-wrap">
            <asp:Image ID="imgAvatarHero" runat="server"
                CssClass="profile-avatar-img"
                Visible="false" />
            <asp:Panel ID="pnlDefaultAvatar" runat="server">
                <div class="profile-avatar-default">👤</div>
            </asp:Panel>
        </div>
        <h2><asp:Label ID="lblUsername" runat="server" /></h2>
        <p class="hero-email"><asp:Label ID="lblEmail" runat="server" /></p>
        <p class="hero-joined">
            🗓️ Member since <asp:Label ID="lblJoined" runat="server" />
        </p>
    </div>

    <div class="profile-container">

        <!-- Upload Avatar -->
        <div class="form-card">
            <h3>🖼️ Profile Picture</h3>

            <asp:Panel ID="pnlImgSuccess" runat="server" Visible="false">
                <div class="success-msg"><asp:Label ID="lblImgSuccess" runat="server" /></div>
            </asp:Panel>
            <asp:Panel ID="pnlImgError" runat="server" Visible="false">
                <div class="error-msg"><asp:Label ID="lblImgError" runat="server" /></div>
            </asp:Panel>

            <div class="avatar-upload-area">
                <asp:Image ID="imgPreview" runat="server"
                    CssClass="avatar-preview"
                    Visible="false" />
                <asp:Panel ID="pnlDefaultPreview" runat="server">
                    <div class="avatar-preview-default">👤</div>
                </asp:Panel>
                <p style="color:#888; font-size:13px; margin-bottom:12px;">
                    JPG, PNG or GIF — Max 2MB
                </p>
                <asp:FileUpload ID="fuAvatar" runat="server"
                    style="margin-bottom:12px;" />
                <br />
                <asp:Button ID="btnUploadAvatar" runat="server"
                    Text="📤 Upload Photo"
                    CssClass="btn-save"
                    OnClick="btnUploadAvatar_Click"
                    CausesValidation="false" />
            </div>
        </div>

        <!-- Edit Profile -->
        <div class="form-card">
            <h3>✏️ Edit Profile</h3>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                <div class="success-msg"><asp:Label ID="lblSuccess" runat="server" /></div>
            </asp:Panel>
            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="error-msg"><asp:Label ID="lblError" runat="server" /></div>
            </asp:Panel>

            <div class="form-group">
                <label>Username</label>
                <asp:TextBox ID="txtUsername" runat="server" placeholder="Your username" />
                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="Username is required"
                    ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server"
                    TextMode="Email" placeholder="Your email" />
                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email is required"
                    ForeColor="Red" Display="Dynamic" />
            </div>

            <asp:Button ID="btnSaveProfile" runat="server"
                Text="💾 Save Profile"
                CssClass="btn-save"
                OnClick="btnSaveProfile_Click" />
        </div>

        <!-- Change Password -->
        <div class="form-card">
            <h3>🔒 Change Password</h3>

            <asp:Panel ID="pnlPwdSuccess" runat="server" Visible="false">
                <div class="success-msg"><asp:Label ID="lblPwdSuccess" runat="server" /></div>
            </asp:Panel>
            <asp:Panel ID="pnlPwdError" runat="server" Visible="false">
                <div class="error-msg"><asp:Label ID="lblPwdError" runat="server" /></div>
            </asp:Panel>

            <div class="form-group">
                <label>Current Password</label>
                <asp:TextBox ID="txtCurrentPassword" runat="server"
                    TextMode="Password" placeholder="Enter current password" />
            </div>

            <div class="form-group">
                <label>New Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server"
                    TextMode="Password" placeholder="Min 6 characters" />
                <p class="hint">💡 Leave blank if you don't want to change password</p>
            </div>

            <div class="form-group">
                <label>Confirm New Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server"
                    TextMode="Password" placeholder="Re-enter new password" />
            </div>

            <asp:Button ID="btnChangePassword" runat="server"
                Text="🔑 Change Password"
                CssClass="btn-save"
                OnClick="btnChangePassword_Click"
                CausesValidation="false" />
        </div>

        <a href="MemberDashboard.aspx" class="btn-back">← Back to Dashboard</a>

    </div>
</div>
</asp:Content>