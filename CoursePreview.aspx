<%@ Page Title="Courses" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="CoursePreview.aspx.cs" 
    Inherits="NihongoQuest.CoursePreview" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .courses-container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .courses-hero {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            text-align: center;
            padding: 60px 20px;
            border-radius: 12px;
            margin-bottom: 40px;
        }
        .courses-hero h2 {
            font-size: 36px;
            margin-bottom: 10px;
        }
        .courses-hero p {
            font-size: 18px;
            opacity: 0.9;
            margin-bottom: 25px;
        }
        .btn-register-now {
            background: white;
            color: #c0392b;
            padding: 14px 36px;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
        }
        .section-title {
            font-size: 26px;
            color: #c0392b;
            margin-bottom: 25px;
            border-bottom: 2px solid #c0392b;
            padding-bottom: 8px;
        }
        .course-cards {
            display: flex;
            gap: 25px;
            flex-wrap: wrap;
            margin-bottom: 50px;
        }
        .course-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            flex: 1;
            min-width: 280px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            border-top: 4px solid #c0392b;
        }
        .course-card .course-icon {
            font-size: 52px;
            margin-bottom: 15px;
        }
        .course-card h3 {
            font-size: 22px;
            margin-bottom: 10px;
            color: #333;
        }
        .course-card p {
            color: #777;
            font-size: 15px;
            line-height: 1.7;
            margin-bottom: 20px;
        }
        .course-tag {
            display: inline-block;
            background: #f4f4f4;
            color: #c0392b;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-right: 5px;
            margin-bottom: 5px;
        }
        .preview-section {
            background: white;
            border-radius: 12px;
            padding: 35px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-bottom: 40px;
        }
        .preview-section h3 {
            color: #c0392b;
            font-size: 22px;
            margin-bottom: 20px;
        }
        .preview-chars {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
        }
        .preview-char {
            background: #fff5f5;
            border: 2px solid #c0392b;
            border-radius: 10px;
            padding: 15px;
            text-align: center;
            width: 80px;
        }
        .preview-char .char { font-size: 28px; color: #333; }
        .preview-char .roma { font-size: 13px; color: #c0392b; font-weight: bold; }
        .locked-section {
            background: #f9f9f9;
            border: 2px dashed #ddd;
            border-radius: 12px;
            padding: 40px;
            text-align: center;
            margin-bottom: 40px;
        }
        .locked-section .lock-icon { font-size: 48px; margin-bottom: 15px; }
        .locked-section h3 { font-size: 22px; margin-bottom: 10px; color: #555; }
        .locked-section p { color: #888; margin-bottom: 20px; }
        .btn-unlock {
            background: #c0392b;
            color: white;
            padding: 14px 36px;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            margin: 5px;
        }
        .btn-login-link {
            background: transparent;
            color: #c0392b;
            border: 2px solid #c0392b;
            padding: 14px 36px;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            margin: 5px;
        }
        .features-section {
            background: white;
            border-radius: 12px;
            padding: 35px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-bottom: 40px;
        }
        .features-grid {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }
        .feature-item {
            flex: 1;
            min-width: 200px;
            text-align: center;
            padding: 20px;
        }
        .feature-item .f-icon { font-size: 36px; margin-bottom: 10px; }
        .feature-item h4 { font-size: 16px; margin-bottom: 8px; }
        .feature-item p { font-size: 14px; color: #888; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="courses-container">

        <!-- Hero -->
        <div class="courses-hero">
            <h2>🎌 Start Learning Japanese Today</h2>
            <p>Master Hiragana, Katakana and JLPT N5 Vocabulary at your own pace</p>
            <asp:Panel ID="pnlGuestCTA" runat="server">
                <a href="Register.aspx" class="btn-register-now">Register Free →</a>
            </asp:Panel>
            <asp:Panel ID="pnlMemberCTA" runat="server" Visible="false">
                <a href="Member/MemberDashboard.aspx" class="btn-register-now">Go to Dashboard →</a>
            </asp:Panel>
        </div>

        <!-- Available Courses -->
        <h2 class="section-title">📚 Available Courses</h2>
        <div class="course-cards">
            <div class="course-card">
                <div class="course-icon">あ</div>
                <h3>Hiragana Basics</h3>
                <p>Learn the 46 fundamental Hiragana characters — the foundation of Japanese writing. Perfect for absolute beginners.</p>
                <span class="course-tag">Beginner</span>
                <span class="course-tag">46 Characters</span>
                <span class="course-tag">Quiz Included</span>
            </div>
            <div class="course-card">
                <div class="course-icon">ア</div>
                <h3>Katakana Basics</h3>
                <p>Master the 46 Katakana characters used for foreign words and loanwords in Japanese.</p>
                <span class="course-tag">Beginner</span>
                <span class="course-tag">46 Characters</span>
                <span class="course-tag">Quiz Included</span>
            </div>
            <div class="course-card">
                <div class="course-icon">語</div>
                <h3>JLPT N5 Vocabulary</h3>
                <p>Study the essential vocabulary required for the JLPT N5 proficiency exam — the first step to Japanese certification.</p>
                <span class="course-tag">N5 Level</span>
                <span class="course-tag">800+ Words</span>
                <span class="course-tag">Quiz Included</span>
            </div>
        </div>

        <!-- Free Preview -->
        <h2 class="section-title">👀 Free Preview — Hiragana</h2>
        <div class="preview-section">
            <h3>First 10 Hiragana Characters</h3>
            <div class="preview-chars">
                <asp:Repeater ID="rptPreview" runat="server">
                    <ItemTemplate>
                        <div class="preview-char">
                            <div class="char"><%# Eval("Japanese") %></div>
                            <div class="roma"><%# Eval("Romaji") %></div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <p style="color:#888; font-size:14px;">
                🔒 Register to unlock all 46 Hiragana, 46 Katakana and 800+ N5 vocabulary words!
            </p>
        </div>

        <!-- Locked Content -->
        <asp:Panel ID="pnlLocked" runat="server">
            <div class="locked-section">
                <div class="lock-icon">🔒</div>
                <h3>Full Access Requires Registration</h3>
                <p>Create a free account to unlock all lessons, interactive quizzes and progress tracking.</p>
                <a href="Register.aspx" class="btn-unlock">Register Free</a>
                <a href="Login.aspx" class="btn-login-link">Already a member? Login</a>
            </div>
        </asp:Panel>

        <!-- Features -->
        <div class="features-section">
            <h2 class="section-title">✨ What You Get</h2>
            <div class="features-grid">
                <div class="feature-item">
                    <div class="f-icon">📖</div>
                    <h4>Structured Lessons</h4>
                    <p>Organized, beginner-friendly content</p>
                </div>
                <div class="feature-item">
                    <div class="f-icon">✏️</div>
                    <h4>Interactive Quizzes</h4>
                    <p>Test yourself with instant feedback</p>
                </div>
                <div class="feature-item">
                    <div class="f-icon">📊</div>
                    <h4>Progress Tracking</h4>
                    <p>Monitor your improvement over time</p>
                </div>
                <div class="feature-item">
                    <div class="f-icon">🎯</div>
                    <h4>JLPT N5 Ready</h4>
                    <p>Prepare for your first Japanese exam</p>
                </div>
            </div>
        </div>

    </div>
</asp:Content>