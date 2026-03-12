<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" 
    Inherits="NihongoQuest.Admin.AdminDashboard" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .admin-container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .admin-banner {
            background: linear-gradient(135deg, #2c3e50, #34495e);
            color: white;
            padding: 30px 40px;
            border-radius: 12px;
            margin-bottom: 35px;
        }
        .admin-banner h2 { font-size: 28px; margin-bottom: 5px; }
        .admin-banner p { opacity: 0.9; }
        .stats-grid {
            display: flex;
            gap: 20px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }
        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 25px 30px;
            flex: 1;
            min-width: 180px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
            text-align: center;
            border-top: 4px solid #c0392b;
        }
        .stat-number { font-size: 36px; font-weight: bold; color: #c0392b; }
        .stat-label { font-size: 14px; color: #888; margin-top: 5px; }
        .section-title {
            font-size: 22px;
            color: #2c3e50;
            margin-bottom: 20px;
            border-bottom: 2px solid #2c3e50;
            padding-bottom: 8px;
        }
        .admin-cards {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 40px;
        }
        .admin-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            flex: 1;
            min-width: 220px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
            text-align: center;
            text-decoration: none;
            color: #333;
            transition: transform 0.2s;
            border-bottom: 4px solid #c0392b;
        }
        .admin-card:hover { transform: translateY(-4px); text-decoration: none; color: #333; }
        .admin-card .card-icon { font-size: 42px; margin-bottom: 12px; }
        .admin-card h4 { font-size: 18px; margin-bottom: 8px; }
        .admin-card p { font-size: 13px; color: #888; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="admin-container">

        <div class="admin-banner">
            <h2>⚙️ Admin Panel</h2>
            <p>Welcome back, <asp:Label ID="lblAdmin" runat="server" />! Manage your website content here.</p>
        </div>

        <!-- Stats -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></div>
                <div class="stat-label">Total Users</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><asp:Label ID="lblTotalLessons" runat="server" Text="0" /></div>
                <div class="stat-label">Total Lessons</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><asp:Label ID="lblTotalVocab" runat="server" Text="0" /></div>
                <div class="stat-label">Vocabulary Words</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><asp:Label ID="lblTotalQuizzes" runat="server" Text="0" /></div>
                <div class="stat-label">Quizzes Taken</div>
            </div>
        </div>

        <!-- Admin Modules -->
        <h3 class="section-title">📋 Management Modules</h3>
        <div class="admin-cards">
            <a href="ManageVocab.aspx" class="admin-card">
                <div class="card-icon">📖</div>
                <h4>Manage Vocabulary</h4>
                <p>Add, edit or delete vocabulary words and lessons</p>
            </a>
            <a href="ManageQuiz.aspx" class="admin-card">
                <div class="card-icon">📝</div>
                <h4>Manage Quiz</h4>
                <p>Add, edit or delete quiz questions</p>
            </a>
            <a href="ManageUsers.aspx" class="admin-card">
                <div class="card-icon">👥</div>
                <h4>Manage Users</h4>
                <p>View, activate or ban registered users</p>
            </a>
        </div>

    </div>
</asp:Content>