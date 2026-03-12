<%@ Page Title="My Progress" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Progress.aspx.cs" 
    Inherits="NihongoQuest.Member.Progress" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .myp-page {
            background: #f7f7f7;
            min-height: calc(100vh - 130px);
            padding-bottom: 50px;
        }
        /* Hero */
        .myp-hero {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 45px 40px;
            text-align: center;
            position: relative;
            overflow: hidden;
            margin-bottom: 0;
        }
        .myp-hero::before {
            content: "📊";
            position: absolute;
            font-size: 180px;
            right: 80px;
            top: -20px;
            opacity: 0.07;
        }
        .myp-hero::after {
            content: "🌸";
            position: absolute;
            font-size: 130px;
            left: 60px;
            top: -10px;
            opacity: 0.07;
        }
        .myp-hero h2 { font-size: 30px; margin-bottom: 8px; position: relative; }
        .myp-hero p { opacity: 0.9; font-size: 16px; position: relative; }

        .myp-container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 35px 20px;
        }

        /* Stats */
        .myp-stats-row {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        .myp-stat-card {
            background: white;
            border-radius: 14px;
            padding: 25px 20px;
            flex: 1;
            min-width: 150px;
            text-align: center;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            border-top: 4px solid #c0392b;
            position: relative;
            overflow: hidden;
        }
        .myp-stat-card .stat-bg {
            position: absolute;
            font-size: 55px;
            bottom: -8px; right: 8px;
            opacity: 0.06;
        }
        .myp-stat-number { font-size: 36px; font-weight: bold; color: #c0392b; }
        .myp-stat-label { font-size: 13px; color: #888; margin-top: 5px; }

        /* Section Cards */
        .myp-section-card {
            background: white;
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            margin-bottom: 25px;
        }
        .myp-section-card h3 {
            color: #333;
            font-size: 18px;
            margin-bottom: 22px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f0f0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* Lesson Progress Bars */
        .myp-lesson-item { margin-bottom: 22px; }
        .myp-lesson-item:last-child { margin-bottom: 0; }
        .myp-lesson-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
            flex-wrap: wrap;
            gap: 5px;
        }
        .myp-lesson-name { font-weight: bold; color: #333; font-size: 15px; }
        .myp-lesson-score { font-size: 13px; color: #888; }
        .myp-badge {
            font-size: 11px;
            background: #fff5f5;
            color: #c0392b;
            padding: 3px 10px;
            border-radius: 12px;
            margin-left: 8px;
            font-weight: bold;
        }
        .myp-bar-container {
            background: #f0f0f0;
            border-radius: 10px;
            height: 14px;
            overflow: hidden;
        }
        .myp-bar-fill {
            height: 100%;
            border-radius: 10px;
            background: linear-gradient(90deg, #e74c3c, #c0392b);
            transition: width 0.6s ease;
        }
        .myp-bar-fill.good { background: linear-gradient(90deg, #27ae60, #2ecc71); }
        .myp-bar-fill.medium { background: linear-gradient(90deg, #f39c12, #f1c40f); }

        .myp-no-data {
            text-align: center; color: #aaa;
            padding: 35px; font-size: 15px;
        }

        /* Back button */
        .myp-btn-back {
            display: inline-block;
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white !important;
            padding: 13px 32px;
            border-radius: 30px;
            text-decoration: none !important;
            font-weight: bold;
            font-size: 15px;
            box-shadow: 0 4px 15px rgba(192,57,43,0.3);
        }
        .myp-btn-back:hover { opacity: 0.9; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<div class="myp-page">

    <!-- Hero -->
    <div class="myp-hero">
        <h2>📊 My Learning Progress</h2>
        <p>Track your quiz results and lesson performance</p>
    </div>

    <div class="myp-container">

        <!-- Stats -->
        <div class="myp-stats-row">
            <div class="myp-stat-card">
                <div class="stat-bg">📝</div>
                <div class="myp-stat-number"><asp:Label ID="lblTotalQuizzes" runat="server" Text="0" /></div>
                <div class="myp-stat-label">Total Quizzes</div>
            </div>
            <div class="myp-stat-card">
                <div class="stat-bg">📈</div>
                <div class="myp-stat-number"><asp:Label ID="lblAvgScore" runat="server" Text="0%" /></div>
                <div class="myp-stat-label">Average Score</div>
            </div>
            <div class="myp-stat-card">
                <div class="stat-bg">🏆</div>
                <div class="myp-stat-number"><asp:Label ID="lblBestScore" runat="server" Text="0%" /></div>
                <div class="myp-stat-label">Best Score</div>
            </div>
            <div class="myp-stat-card">
                <div class="stat-bg">📚</div>
                <div class="myp-stat-number"><asp:Label ID="lblLessonsAttempted" runat="server" Text="0" /></div>
                <div class="myp-stat-label">Lessons Attempted</div>
            </div>
        </div>

        <!-- Progress by Lesson -->
        <div class="myp-section-card">
            <h3>📚 Progress by Lesson</h3>
            <asp:Repeater ID="rptLessonProgress" runat="server">
                <ItemTemplate>
                    <div class="myp-lesson-item">
                        <div class="myp-lesson-info">
                            <div>
                                <span class="myp-lesson-name"><%# Eval("Title") %></span>
                                <span class="myp-badge"><%# Eval("Attempts") %> attempt(s)</span>
                            </div>
                            <span class="myp-lesson-score">
                                Best: <%# Eval("BestScore") %>% &nbsp;|&nbsp; Avg: <%# Eval("AvgScore") %>%
                            </span>
                        </div>
                        <div class="myp-bar-container">
                            <div class="myp-bar-fill <%# GetBarColor(Convert.ToDouble(Eval("BestScore"))) %>"
                                 style="width:<%# Eval("BestScore") %>%;">
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Panel ID="pnlNoLesson" runat="server" Visible="false">
                <div class="myp-no-data">📭 No quiz attempts yet. Start a lesson to see your progress!</div>
            </asp:Panel>
        </div>

        <!-- Quiz History -->
        <div class="myp-section-card">
            <h3>🕐 Full Quiz History</h3>
            <asp:GridView ID="gvHistory" runat="server"
                AutoGenerateColumns="false"
                CssClass="table"
                GridLines="None"
                EmptyDataText="No quiz history yet.">
                <Columns>
                    <asp:BoundField DataField="LessonTitle" HeaderText="Lesson" />
                    <asp:BoundField DataField="Score" HeaderText="Score" />
                    <asp:BoundField DataField="TotalQuestions" HeaderText="Total" />
                    <asp:TemplateField HeaderText="Percentage">
                        <ItemTemplate>
                            <%# String.Format("{0:0.0}%", Convert.ToDouble(Eval("Score")) / Convert.ToDouble(Eval("TotalQuestions")) * 100) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Grade">
                        <ItemTemplate>
                            <%# GetGrade(Convert.ToDouble(Eval("Score")) / Convert.ToDouble(Eval("TotalQuestions")) * 100) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TakenAt" HeaderText="Date" DataFormatString="{0:dd MMM yyyy hh:mm tt}" />
                </Columns>
            </asp:GridView>
        </div>

        <!-- Back Button -->
        <div style="text-align:center; margin-top:10px;">
            <a href="MemberDashboard.aspx" class="myp-btn-back">← Back to Dashboard</a>
        </div>

    </div>
</div>
</asp:Content>