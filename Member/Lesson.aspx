<%@ Page Title="Lesson" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Lesson.aspx.cs" 
    Inherits="NihongoQuest.Member.Lesson" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .lesson-page {
            background: #f7f7f7;
            min-height: calc(100vh - 130px);
            padding-bottom: 50px;
        }
        .lesson-hero {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 45px 40px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        .lesson-hero::before {
            content: "あいうえお";
            position: absolute;
            font-size: 80px;
            left: 0; right: 0;
            bottom: -20px;
            opacity: 0.06;
            letter-spacing: 20px;
            text-align: center;
        }
        .lesson-hero::after {
            content: "⛩️";
            position: absolute;
            font-size: 150px;
            right: 60px;
            top: -20px;
            opacity: 0.08;
        }
        .lesson-hero h2 { font-size: 30px; margin-bottom: 8px; position: relative; }
        .lesson-hero p { opacity: 0.9; font-size: 16px; position: relative; }
        .lesson-container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 35px 20px;
        }
        .hint-text {
            text-align: center;
            color: #aaa;
            font-size: 14px;
            margin-bottom: 20px;
        }
        .vocab-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 18px;
            margin-bottom: 35px;
            justify-content: center;
        }
        .flip-card {
            width: 155px;
            height: 155px;
            perspective: 1000px;
            cursor: pointer;
        }
        .flip-card-inner {
            position: relative;
            width: 100%;
            height: 100%;
            transition: transform 0.6s;
            transform-style: preserve-3d;
        }
        .flip-card.flipped .flip-card-inner {
            transform: rotateY(180deg);
        }
        .flip-card-front,
        .flip-card-back {
            position: absolute;
            width: 100%;
            height: 100%;
            backface-visibility: hidden;
            -webkit-backface-visibility: hidden;
            border-radius: 14px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 14px rgba(0,0,0,0.09);
            padding: 12px;
            text-align: center;
            box-sizing: border-box;
        }
        .flip-card-front {
            background: white;
            border-top: 4px solid #c0392b;
        }
        .flip-card-back {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            transform: rotateY(180deg);
        }
        .flip-card-front .japanese {
            font-size: 38px;
            margin-bottom: 6px;
            color: #333;
            word-break: break-all;
            line-height: 1.2;
            max-width: 100%;
        }
        .flip-card-front .romaji {
            font-size: 12px;
            color: #c0392b;
            font-weight: bold;
            word-break: break-all;
        }
        .flip-card-back .english {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
            word-break: break-word;
            line-height: 1.3;
        }
        .flip-card-back .romaji-back {
            font-size: 12px;
            opacity: 0.85;
            word-break: break-all;
        }
        .flip-card-back .flip-hint {
            font-size: 10px;
            opacity: 0.65;
            margin-top: 6px;
        }
        .btn-flip-all {
            background: white;
            color: #c0392b;
            border: 2px solid #c0392b;
            padding: 10px 22px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            margin-bottom: 22px;
            transition: all 0.2s;
        }
        .btn-flip-all:hover { background: #c0392b; color: white; }
        .btn-quiz {
            display: inline-block;
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 14px 38px;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            box-shadow: 0 4px 15px rgba(192,57,43,0.3);
        }
        .btn-back {
            display: inline-block;
            background: white;
            color: #888;
            border: 2px solid #ddd;
            padding: 14px 38px;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            margin-right: 12px;
        }
        .btn-back:hover { border-color: #c0392b; color: #c0392b; text-decoration: none; }
        .card-count {
            text-align: center;
            background: white;
            display: inline-block;
            padding: 6px 18px;
            border-radius: 20px;
            font-size: 13px;
            color: #888;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            margin-bottom: 20px;
        }
    </style>

    <script type="text/javascript">
        function toggleFlip(card) {
            card.classList.toggle('flipped');
        }
        function flipAll() {
            document.querySelectorAll('.flip-card').forEach(function (c) {
                c.classList.add('flipped');
            });
        }
        function resetAll() {
            document.querySelectorAll('.flip-card').forEach(function (c) {
                c.classList.remove('flipped');
            });
        }
    </script>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="lesson-page">

        <!-- Hero Banner -->
        <div class="lesson-hero">
            <h2>📖 <asp:Label ID="lblLessonTitle" runat="server" /></h2>
            <p><asp:Label ID="lblLessonDesc" runat="server" /></p>
        </div>

        <div class="lesson-container">

            <h3 style="color:#333; margin-bottom:6px; text-align:center; font-size:20px;">🗂️ Vocabulary Flash Cards</h3>
            <p class="hint-text">Click a card to flip and reveal the meaning!</p>

            <div style="text-align:center;">
                <button type="button" class="btn-flip-all" onclick="flipAll()">🔄 Flip All</button>
                <button type="button" class="btn-flip-all" onclick="resetAll()" style="margin-left:10px;">↩️ Reset</button>
            </div>

            <div style="text-align:center;">
                <span class="card-count">
                    📇 <asp:Label ID="lblCardCount" runat="server" /> cards in this lesson
                </span>
            </div>

            <div class="vocab-grid">
                <asp:Repeater ID="rptVocab" runat="server">
                    <ItemTemplate>
                        <div class="flip-card" onclick="toggleFlip(this)">
                            <div class="flip-card-inner">
                                <div class="flip-card-front">
                                    <div class="japanese"><%# Eval("Japanese") %></div>
                                    <div class="romaji"><%# Eval("Romaji") %></div>
                                </div>
                                <div class="flip-card-back">
                                    <div class="english"><%# Eval("English") %></div>
                                    <div class="romaji-back"><%# Eval("Romaji") %></div>
                                    <div class="flip-hint">tap to flip back</div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div style="text-align:center; margin-top:10px;">
                <a href="MemberDashboard.aspx" class="btn-back">← Back</a>
                <asp:HyperLink ID="lnkQuiz" runat="server" CssClass="btn-quiz">✏️ Take Quiz →</asp:HyperLink>
            </div>

        </div>
    </div>
</asp:Content>