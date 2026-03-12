<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Default.aspx.cs" 
    Inherits="NihongoQuest._Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .japanese-chars {
            font-size: 48px;
            letter-spacing: 15px;
            margin-bottom: 20px;
        }
        .features {
            padding: 70px 20px;
            background: #f7f7f7;
            text-align: center;
        }
        .features h2 { font-size: 32px; color: #c0392b; margin-bottom: 10px; }
        .features .subtitle { color: #888; font-size: 16px; margin-bottom: 45px; }
        .cards-container {
            display: flex;
            gap: 25px;
            justify-content: center;
            flex-wrap: wrap;
            max-width: 1100px;
            margin: 0 auto;
        }
        .feature-card {
            background: white;
            border-radius: 16px;
            padding: 35px 28px;
            flex: 1;
            min-width: 220px;
            max-width: 260px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.07);
            transition: transform 0.2s, box-shadow 0.2s;
            position: relative;
            overflow: hidden;
            text-align: center;
        }
        .feature-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 4px;
            background: linear-gradient(90deg, #c0392b, #e74c3c);
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }
        .feature-card .bg-char {
            position: absolute;
            bottom: -10px;
            right: 10px;
            font-size: 70px;
            opacity: 0.05;
            line-height: 1;
        }
        .card-icon { font-size: 42px; margin-bottom: 15px; }
        .feature-card h3 { font-size: 18px; color: #222; margin-bottom: 10px; }
        .feature-card p { font-size: 14px; color: #777; line-height: 1.7; }
        .stats-banner {
            background: linear-gradient(135deg, #c0392b, #922b21);
            padding: 50px 20px;
            text-align: center;
        }
        .stats-row {
            display: flex;
            justify-content: center;
            gap: 60px;
            flex-wrap: wrap;
            max-width: 900px;
            margin: 0 auto;
        }
        .stat-item { color: white; }
        .stat-num { font-size: 42px; font-weight: bold; display: block; margin-bottom: 5px; }
        .stat-lbl { font-size: 15px; opacity: 0.85; }
        .cta-section {
            background: #f7f7f7;
            padding: 70px 20px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        .cta-section::before {
            content: "日本語";
            position: absolute;
            font-size: 160px;
            color: #eee;
            left: -20px;
            top: 50%;
            transform: translateY(-50%);
            font-weight: bold;
            line-height: 1;
        }
        .cta-section::after {
            content: "学習";
            position: absolute;
            font-size: 160px;
            color: #eee;
            right: -20px;
            top: 50%;
            transform: translateY(-50%);
            font-weight: bold;
            line-height: 1;
        }
        .cta-section h2 { font-size: 32px; color: #222; margin-bottom: 12px; position: relative; }
        .cta-section p { color: #777; font-size: 16px; margin-bottom: 30px; position: relative; }
        .cta-section a { position: relative; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO SECTION -->
    <section class="hero" style="background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('Images/japan-bg.jpg') center/cover no-repeat;">
        <div class="japanese-chars">あ い う え お</div>
        <h1>Welcome to Nihongo Quest</h1>
        <p>Learn Japanese Hiragana, Katakana & JLPT N5 Vocabulary</p>
        <a href="Register.aspx" class="btn-primary">Start Learning Free</a>
        <a href="CoursePreview.aspx" class="btn-secondary">Preview Courses</a>
    </section>

    <!-- FEATURES SECTION -->
    <section class="features">
        <h2>Why Nihongo Quest?</h2>
        <p class="subtitle">Everything you need to start your Japanese learning journey</p>
        <div class="cards-container">
            <div class="feature-card">
                <div class="card-icon">📖</div>
                <h3>Structured Lessons</h3>
                <p>Learn Hiragana, Katakana and N5 vocabulary through organized, beginner-friendly lessons.</p>
                <div class="bg-char">あ</div>
            </div>
            <div class="feature-card">
                <div class="card-icon">✏️</div>
                <h3>Interactive Quizzes</h3>
                <p>Test your knowledge with instant-feedback quizzes to reinforce what you've learned.</p>
                <div class="bg-char">ア</div>
            </div>
            <div class="feature-card">
                <div class="card-icon">📊</div>
                <h3>Progress Tracking</h3>
                <p>Monitor your quiz scores and track your improvement over time on your dashboard.</p>
                <div class="bg-char">語</div>
            </div>
            <div class="feature-card">
                <div class="card-icon">⏸️</div>
                <h3>Save & Resume</h3>
                <p>Pause your quiz anytime and pick up right where you left off — learning at your pace.</p>
                <div class="bg-char">休</div>
            </div>
        </div>
    </section>

    <!-- STATS BANNER -->
    <section class="stats-banner">
        <div class="stats-row">
            <div class="stat-item">
                <span class="stat-num">46</span>
                <span class="stat-lbl">Hiragana Characters</span>
            </div>
            <div class="stat-item">
                <span class="stat-num">46</span>
                <span class="stat-lbl">Katakana Characters</span>
            </div>
            <div class="stat-item">
                <span class="stat-num">800+</span>
                <span class="stat-lbl">N5 Vocabulary Words</span>
            </div>
            <div class="stat-item">
                <span class="stat-num">3</span>
                <span class="stat-lbl">Learning Modules</span>
            </div>
        </div>
    </section>

    <!-- CTA SECTION -->
    <section class="cta-section">
        <h2>Ready to Start Your Japanese Journey?</h2>
        <p>Join Nihongo Quest today and begin mastering Japanese from scratch.</p>
        <a href="Register.aspx" class="btn-primary"
           style="background-color:#c0392b; color:white;">
            Register Now — It's Free!
        </a>
    </section>

    <!-- ABOUT SECTION -->
    <section style="background:white; padding:70px 20px;">
        <div style="max-width:1100px; margin:0 auto; display:flex; gap:40px; align-items:center; flex-wrap:wrap;">

            <!-- 3 Photos -->
            <div style="flex:1; min-width:280px;">
                <img src="Images/japanese-writing.jpg"
                     alt="Japanese Writing"
                     style="width:100%; border-radius:12px; box-shadow:0 8px 25px rgba(0,0,0,0.15); margin-bottom:15px;" />
                <div style="display:flex; gap:15px;">
                    <img src="Images/japan-culture.jpg"
                         alt="Japan Culture"
                         style="width:50%; border-radius:12px; box-shadow:0 8px 25px rgba(0,0,0,0.15); object-fit:cover;" />
                    <img src="Images/japan-bg.jpg"
                         alt="Japan Temple"
                         style="width:50%; border-radius:12px; box-shadow:0 8px 25px rgba(0,0,0,0.15); object-fit:cover;" />
                </div>
            </div>

            <!-- Text -->
            <div style="flex:1; min-width:280px;">
                <h2 style="font-size:32px; color:#c0392b; margin-bottom:15px;">
                    Why Learn Japanese?
                </h2>
                <p style="font-size:16px; color:#555; line-height:1.8; margin-bottom:15px;">
                    Japanese is spoken by over 125 million people worldwide. Whether you're
                    planning to travel to Japan, watch anime without subtitles, or take the
                    JLPT exam — Nihongo Quest is your perfect starting point.
                </p>
                <p style="font-size:16px; color:#555; line-height:1.8; margin-bottom:20px;">
                    Our structured approach takes you from zero knowledge to confidently
                    reading Hiragana and Katakana, with essential N5 vocabulary to get
                    you started on real conversations.
                </p>
                <div style="display:flex; gap:15px; flex-wrap:wrap; margin-bottom:25px;">
                    <div style="background:#fff5f5; border-left:3px solid #c0392b; padding:10px 15px; border-radius:8px; font-size:14px; color:#555;">
                        🎌 <b>JLPT N5</b> preparation
                    </div>
                    <div style="background:#fff5f5; border-left:3px solid #c0392b; padding:10px 15px; border-radius:8px; font-size:14px; color:#555;">
                        ✍️ <b>Read & Write</b> Hiragana
                    </div>
                    <div style="background:#fff5f5; border-left:3px solid #c0392b; padding:10px 15px; border-radius:8px; font-size:14px; color:#555;">
                        🗣️ <b>Essential</b> vocabulary
                    </div>
                </div>
                <a href="CoursePreview.aspx" class="btn-primary"
                   style="background:#c0392b; color:white; display:inline-block;">
                    Explore Courses →
                </a>
            </div>

        </div>
    </section>

</asp:Content>