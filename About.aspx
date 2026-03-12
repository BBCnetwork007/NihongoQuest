<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="About.aspx.cs" 
    Inherits="NihongoQuest.About" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .about-container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .about-hero {
            background: linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)), 
                        url('../Images/japan-bg.jpg') center/cover no-repeat;
            color: white;
            text-align: center;
            padding: 80px 20px;
            margin-bottom: 60px;
        }
        .about-hero h1 { font-size: 42px; margin-bottom: 15px; }
        .about-hero p { font-size: 18px; opacity: 0.9; max-width: 600px; margin: 0 auto; }
        .section {
            margin-bottom: 60px;
        }
        .section-title {
            font-size: 28px;
            color: #c0392b;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 3px solid #c0392b;
            display: inline-block;
        }
        .section p {
            font-size: 16px;
            color: #555;
            line-height: 1.9;
            margin-bottom: 15px;
        }
        .team-grid {
            display: flex;
            gap: 25px;
            flex-wrap: wrap;
            margin-top: 25px;
        }
        .team-card {
            background: white;
            border-radius: 12px;
            padding: 30px 25px;
            text-align: center;
            flex: 1;
            min-width: 200px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            border-top: 4px solid #c0392b;
        }
        .team-card .avatar {
            font-size: 52px;
            margin-bottom: 12px;
        }
        .team-card h4 {
            font-size: 16px;
            color: #333;
            margin-bottom: 5px;
        }
        .team-card .tp {
            font-size: 13px;
            color: #c0392b;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .team-card .role {
            font-size: 13px;
            color: #888;
        }
        .mission-grid {
            display: flex;
            gap: 25px;
            flex-wrap: wrap;
            margin-top: 25px;
        }
        .mission-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            flex: 1;
            min-width: 220px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            text-align: center;
        }
        .mission-card .icon { font-size: 40px; margin-bottom: 12px; }
        .mission-card h4 { font-size: 17px; margin-bottom: 8px; color: #333; }
        .mission-card p { font-size: 14px; color: #888; }
        .tech-list {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            margin-top: 20px;
        }
        .tech-badge {
            background: #fff5f5;
            border: 2px solid #c0392b;
            color: #c0392b;
            padding: 8px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
        }
        .info-card {
            background: white;
            border-radius: 12px;
            padding: 30px 35px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            margin-top: 25px;
        }
        .info-row {
            display: flex;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
            font-size: 15px;
        }
        .info-row:last-child { border-bottom: none; }
        .info-label {
            font-weight: bold;
            color: #555;
            min-width: 180px;
        }
        .info-value { color: #333; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Hero -->
    <div class="about-hero">
        <h1>🎌 About Nihongo Quest</h1>
        <p>A web-based Japanese learning platform built with passion by Group 12, APU</p>
    </div>

    <div class="about-container">

        <!-- About the Project -->
        <div class="section">
            <h2 class="section-title">📖 About the Project</h2>
            <p>
                Nihongo Quest is a web-based Japanese language learning system developed as part of the 
                CT050-3-2-WAPP Web Application Programming assignment at Asia Pacific University (APU).
            </p>
            <p>
                The platform provides structured lessons covering Hiragana, Katakana and JLPT N5 vocabulary, 
                complete with interactive quizzes, progress tracking and a full admin management system.
            </p>
            <p>
                Our goal is to make Japanese learning accessible, structured and enjoyable for beginners 
                who want to take their first steps toward Japanese language proficiency.
            </p>
        </div>

        <!-- Mission -->
        <div class="section">
            <h2 class="section-title">🎯 Our Mission</h2>
            <div class="mission-grid">
                <div class="mission-card">
                    <div class="icon">📚</div>
                    <h4>Structured Learning</h4>
                    <p>Organized lessons from beginner to JLPT N5 level</p>
                </div>
                <div class="mission-card">
                    <div class="icon">✏️</div>
                    <h4>Interactive Quizzes</h4>
                    <p>Test your knowledge with instant feedback</p>
                </div>
                <div class="mission-card">
                    <div class="icon">📊</div>
                    <h4>Progress Tracking</h4>
                    <p>Monitor your improvement with detailed statistics</p>
                </div>
                <div class="mission-card">
                    <div class="icon">🔓</div>
                    <h4>Free Access</h4>
                    <p>Register for free and start learning immediately</p>
                </div>
            </div>
        </div>

        <!-- Assignment Info -->
        <div class="section">
            <h2 class="section-title">📋 Assignment Details</h2>
            <div class="info-card">
                <div class="info-row">
                    <span class="info-label">Module</span>
                    <span class="info-value">CT050-3-2-WAPP — Web Application Programming</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Assignment</span>
                    <span class="info-value">Group Assignment — Web-Based System</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Group</span>
                    <span class="info-value">Group 12 — APD2F2506CS(AI)</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Lecturer</span>
                    <span class="info-value">TS. Muhammad Nur Affendy</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Institution</span>
                    <span class="info-value">Asia Pacific University of Technology & Innovation (APU)</span>
                </div>
            </div>
        </div>

        <!-- Tech Stack -->
        <div class="section">
            <h2 class="section-title">⚙️ Technologies Used</h2>
            <div class="tech-list">
                <span class="tech-badge">ASP.NET Web Forms</span>
                <span class="tech-badge">C#</span>
                <span class="tech-badge">.NET Framework 4.7.2</span>
                <span class="tech-badge">SQL Server LocalDB</span>
                <span class="tech-badge">HTML5</span>
                <span class="tech-badge">CSS3</span>
                <span class="tech-badge">Bootstrap</span>
            </div>
        </div>

        <!-- Team -->
        <div class="section">
            <h2 class="section-title">👥 Our Team</h2>
            <div class="team-grid">
                <div class="team-card">
                    <div class="avatar">👨‍💻</div>
                    <h4>Aloysius Chan Jia Xing</h4>
                    <div class="tp">TP082811</div>
                    <div class="role">Developer</div>
                </div>
                <div class="team-card">
                    <div class="avatar">👨‍💻</div>
                    <h4>Cheang Eugene</h4>
                    <div class="tp">TP080344</div>
                    <div class="role">Developer</div>
                </div>
                <div class="team-card">
                    <div class="avatar">👨‍💻</div>
                    <h4>John Tan Sze Jun</h4>
                    <div class="tp">TP082746</div>
                    <div class="role">Developer</div>
                </div>
                <div class="team-card">
                    <div class="avatar">👨‍💻</div>
                    <h4>Ong Shiang</h4>
                    <div class="tp">TP083087</div>
                    <div class="role">Developer</div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>