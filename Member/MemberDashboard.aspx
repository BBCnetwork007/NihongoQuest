<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="MemberDashboard.aspx.cs" 
    Inherits="NihongoQuest.Member.MemberDashboard" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .dashboard-page {
            background: #f7f7f7;
            min-height: calc(100vh - 130px);
            padding: 40px 20px;
        }
        .dashboard-container { max-width: 1100px; margin: 0 auto; }

        /* Welcome Banner */
        .welcome-banner {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 35px 45px;
            border-radius: 16px;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }
        .welcome-banner::before {
            content: "⛩️";
            position: absolute;
            font-size: 140px;
            right: 40px;
            top: -15px;
            opacity: 0.1;
        }
        .welcome-banner::after {
            content: "🌸";
            position: absolute;
            font-size: 100px;
            right: 200px;
            top: -10px;
            opacity: 0.08;
        }
        .welcome-banner h2 { font-size: 28px; margin-bottom: 6px; position: relative; }
        .welcome-banner p { opacity: 0.9; margin-bottom: 12px; position: relative; }
        .welcome-banner a {
            color: white; opacity: 0.85; font-size: 14px;
            position: relative; text-decoration: none;
        }
        .welcome-banner a:hover { opacity: 1; text-decoration: underline; }

        /* Stats */
        .stats-grid {
            display: flex; gap: 20px; margin-bottom: 35px; flex-wrap: wrap;
        }
        .stat-card {
            background: white; border-radius: 14px; padding: 25px 30px;
            flex: 1; min-width: 180px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            text-align: center; border-top: 4px solid #c0392b;
            position: relative; overflow: hidden;
        }
        .stat-card .stat-bg {
            position: absolute; font-size: 60px;
            bottom: -8px; right: 8px; opacity: 0.06;
        }
        .stat-number { font-size: 38px; font-weight: bold; color: #c0392b; }
        .stat-label { font-size: 14px; color: #888; margin-top: 5px; }

        /* Section title */
        .section-title {
            font-size: 20px; color: #333; margin-bottom: 18px;
            padding-bottom: 10px; border-bottom: 2px solid #eee;
        }

        /* Lesson Cards */
        .lessons-grid {
            display: flex; gap: 20px; flex-wrap: wrap; margin-bottom: 15px;
        }
        .lesson-card {
            background: white; border-radius: 14px;
            flex: 1; min-width: 240px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .lesson-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 28px rgba(0,0,0,0.13);
        }
        .lesson-banner {
            height: 100px;
            display: flex; align-items: center; justify-content: center;
            font-size: 55px; position: relative; overflow: hidden;
        }
        .lesson-banner::after {
            position: absolute; font-size: 90px;
            right: 15px; opacity: 0.12; color: white;
        }
        .lesson-card:nth-child(1) .lesson-banner {
            background: linear-gradient(135deg, #c0392b, #e74c3c);
        }
        .lesson-card:nth-child(1) .lesson-banner::after { content: "あいう"; font-size: 28px; letter-spacing: 5px; }
        .lesson-card:nth-child(2) .lesson-banner {
            background: linear-gradient(135deg, #922b21, #c0392b);
        }
        .lesson-card:nth-child(2) .lesson-banner::after { content: "アイウ"; font-size: 28px; letter-spacing: 5px; }
        .lesson-card:nth-child(3) .lesson-banner {
            background: linear-gradient(135deg, #7b241c, #922b21);
        }
        .lesson-card:nth-child(3) .lesson-banner::after { content: "語学"; font-size: 36px; letter-spacing: 5px; }
        .lesson-body { padding: 18px 22px; }
        .lesson-body h4 { font-size: 17px; margin-bottom: 5px; color: #222; }
        .lesson-body p { font-size: 13px; color: #888; margin: 0; }
        .lesson-card a { text-decoration: none; color: inherit; display: block; }
        .resume-badge {
            background: #fff3cd; color: #856404;
            padding: 6px 12px; border-radius: 8px;
            font-size: 12px; margin: 0 22px 15px;
            display: inline-block;
        }
        .resume-badge a { color: #856404; font-weight: bold; text-decoration: underline; }

        /* JP Divider */
        .jp-divider {
            text-align: center; font-size: 22px;
            letter-spacing: 10px; color: #ddd; margin: 5px 0 28px;
        }

        /* Progress section */
        .progress-section {
            background: white; border-radius: 14px; padding: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07); margin-bottom: 30px;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<div class="dashboard-page">
<div class="dashboard-container">

    <!-- Welcome Banner -->
    <div class="welcome-banner">
        <h2>こんにちは, <asp:Label ID="lblUsername" runat="server" />! 👋</h2>
        <p>Continue your Japanese learning journey today.</p>
        <a href="Profile.aspx">✏️ Edit Profile</a>
    </div>

    <!-- Stats -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-bg">📝</div>
            <div class="stat-number"><asp:Label ID="lblTotalQuizzes" runat="server" Text="0" /></div>
            <div class="stat-label">Quizzes Taken</div>
        </div>
        <div class="stat-card">
            <div class="stat-bg">⭐</div>
            <div class="stat-number"><asp:Label ID="lblAvgScore" runat="server" Text="0%" /></div>
            <div class="stat-label">Average Score</div>
        </div>
        <div class="stat-card">
            <div class="stat-bg">📚</div>
            <div class="stat-number"><asp:Label ID="lblLessonsCount" runat="server" Text="0" /></div>
            <div class="stat-label">Lessons Available</div>
        </div>
    </div>

    <!-- Divider -->
    <div class="jp-divider">あ &nbsp; い &nbsp; う &nbsp; え &nbsp; お</div>

    <!-- Lessons -->
    <div class="section-title">📚 Available Lessons</div>
    <div class="lessons-grid">

        <div class="lesson-card">
            <a href="Lesson.aspx?id=1">
                <div class="lesson-banner">あ</div>
                <div class="lesson-body">
                    <h4>Hiragana Basics</h4>
                    <p>Learn the 46 basic Hiragana characters</p>
                </div>
            </a>
            <asp:Panel ID="pnlResume1" runat="server" Visible="false">
                <div class="resume-badge">
                    ⏸️ Quiz in progress — <a href="Quiz.aspx?id=1&resume=1">Resume</a>
                </div>
            </asp:Panel>
        </div>

        <div class="lesson-card">
            <a href="Lesson.aspx?id=2">
                <div class="lesson-banner">ア</div>
                <div class="lesson-body">
                    <h4>Katakana Basics</h4>
                    <p>Learn the 46 basic Katakana characters</p>
                </div>
            </a>
            <asp:Panel ID="pnlResume2" runat="server" Visible="false">
                <div class="resume-badge">
                    ⏸️ Quiz in progress — <a href="Quiz.aspx?id=2&resume=1">Resume</a>
                </div>
            </asp:Panel>
        </div>

        <div class="lesson-card">
            <a href="Lesson.aspx?id=3">
                <div class="lesson-banner">語</div>
                <div class="lesson-body">
                    <h4>JLPT N5 Vocabulary</h4>
                    <p>Essential words for JLPT N5 exam</p>
                </div>
            </a>
            <asp:Panel ID="pnlResume3" runat="server" Visible="false">
                <div class="resume-badge">
                    ⏸️ Quiz in progress — <a href="Quiz.aspx?id=3&resume=1">Resume</a>
                </div>
            </asp:Panel>
        </div>

    </div>

    <!-- View Progress Button -->
    <div style="text-align:center; margin:25px 0 35px;">
        <a href="Progress.aspx" style="background:linear-gradient(135deg,#c0392b,#922b21); color:white; padding:13px 35px; border-radius:30px; text-decoration:none; font-weight:bold; font-size:15px; box-shadow:0 4px 15px rgba(192,57,43,0.3);">
            📊 View My Progress →
        </a>
    </div>

    <!-- Recent Results -->
    <div class="section-title">📈 Recent Quiz Results</div>
    <div class="progress-section">
        <asp:GridView ID="gvResults" runat="server"
            AutoGenerateColumns="false"
            CssClass="table"
            GridLines="None"
            EmptyDataText="No quiz results yet. Take a quiz to get started!">
            <Columns>
                <asp:BoundField DataField="Title" HeaderText="Lesson" />
                <asp:BoundField DataField="Score" HeaderText="Score" />
                <asp:BoundField DataField="TotalQuestions" HeaderText="Total" />
                <asp:BoundField DataField="TakenAt" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
            </Columns>
        </asp:GridView>
    </div>

</div>
</div>
</asp:Content>