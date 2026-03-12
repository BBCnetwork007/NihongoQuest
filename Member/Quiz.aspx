<%@ Page Title="Quiz" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="Quiz.aspx.cs" 
    Inherits="NihongoQuest.Member.Quiz" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .quiz-page {
            min-height: calc(100vh - 130px);
            background: linear-gradient(135deg, #f9f9f9 0%, #fff5f5 100%);
            padding: 40px 20px;
        }
        .quiz-container {
            max-width: 680px;
            margin: 0 auto;
        }
        /* Header */
        .quiz-header {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 22px 30px;
            border-radius: 14px;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .quiz-header h2 { font-size: 20px; margin: 0; }
        .quiz-badge {
            background: rgba(255,255,255,0.2);
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
        }
        /* Progress Bar */
        .quiz-progressbar-wrap {
            background: #e0e0e0;
            border-radius: 10px;
            height: 8px;
            margin-bottom: 25px;
            overflow: hidden;
        }
        .quiz-progressbar-fill {
            height: 100%;
            background: linear-gradient(90deg, #c0392b, #e74c3c);
            border-radius: 10px;
            transition: width 0.4s ease;
        }
        /* Saved Banner */
        .saved-banner {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffc107;
            border-radius: 12px;
            padding: 12px 20px;
            margin-bottom: 20px;
            font-size: 14px;
            text-align: center;
        }
        /* Question Card */
        .question-card {
            background: white;
            border-radius: 16px;
            padding: 40px 35px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
            margin-bottom: 15px;
        }
        .question-number {
            font-size: 12px;
            font-weight: bold;
            color: #c0392b;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 12px;
        }
        .question-text {
            font-size: 26px;
            font-weight: bold;
            color: #222;
            margin-bottom: 30px;
            text-align: center;
            line-height: 1.4;
        }
        /* Options */
        .options-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 20px;
        }
        .option-btn {
            padding: 18px 15px;
            border: 2px solid #eee;
            border-radius: 12px;
            background: #fafafa;
            font-size: 17px;
            cursor: pointer;
            text-align: center;
            width: 100%;
            transition: all 0.15s;
            font-weight: 500;
            color: #333;
        }
        .option-btn:hover:enabled {
            border-color: #c0392b;
            background: #fff5f5;
            color: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(192,57,43,0.15);
        }
        .option-btn:disabled { cursor: not-allowed; opacity: 0.7; }
        /* Feedback */
        .feedback-msg {
            padding: 14px 18px;
            border-radius: 12px;
            text-align: center;
            font-size: 16px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .feedback-correct {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .feedback-wrong {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        /* Buttons */
        .btn-next {
            display: block;
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-bottom: 10px;
        }
        .btn-next:hover { opacity: 0.9; }
        .btn-pause {
            display: block;
            width: 100%;
            padding: 12px;
            background: white;
            color: #999;
            border: 2px solid #eee;
            border-radius: 12px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            text-align: center;
        }
        .btn-pause:hover { border-color: #c0392b; color: #c0392b; }
        /* Result Card */
        .result-card {
            background: white;
            border-radius: 16px;
            padding: 60px 40px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }
        .result-emoji { font-size: 70px; margin-bottom: 15px; }
        .result-score {
            font-size: 70px;
            font-weight: bold;
            color: #c0392b;
            line-height: 1;
            margin-bottom: 10px;
        }
        .result-percent {
            font-size: 22px;
            color: #888;
            margin-bottom: 8px;
        }
        .result-grade {
            font-size: 18px;
            color: #333;
            font-weight: bold;
            margin-bottom: 35px;
        }
        .result-actions { display: flex; gap: 15px; justify-content: center; flex-wrap: wrap; }
        .btn-dashboard {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 13px 30px;
            border-radius: 30px;
            font-size: 15px;
            font-weight: bold;
            text-decoration: none;
        }
        .btn-retry {
            background: white;
            color: #c0392b;
            border: 2px solid #c0392b;
            padding: 13px 30px;
            border-radius: 30px;
            font-size: 15px;
            font-weight: bold;
            text-decoration: none;
        }
        /* Paused Card */
        .paused-card {
            background: white;
            border-radius: 16px;
            padding: 60px 40px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }
        .paused-card h3 { font-size: 26px; color: #333; margin-bottom: 10px; }
        .paused-card p { color: #888; font-size: 15px; margin-bottom: 30px; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="quiz-page">
        <div class="quiz-container">

            <asp:Panel ID="pnlQuiz" runat="server">

                <!-- Saved Banner -->
                <asp:Panel ID="pnlSavedBanner" runat="server" Visible="false">
                    <div class="saved-banner">
                        ⏸️ Resuming from Question <asp:Label ID="lblSavedQ" runat="server" /> — good luck!
                    </div>
                </asp:Panel>

                <!-- Header -->
                <div class="quiz-header">
                    <h2>📝 <asp:Label ID="lblLessonTitle" runat="server" /></h2>
                    <div class="quiz-badge">
                        Q<asp:Label ID="lblCurrent" runat="server" /> / <asp:Label ID="lblTotal" runat="server" />
                    </div>
                </div>

                <!-- Progress Bar -->
                <div class="quiz-progressbar-wrap">
                    <asp:Panel ID="pnlProgressBar" runat="server"
                        CssClass="quiz-progressbar-fill"
                        style="width:0%" />
                </div>

                <!-- Question Card -->
                <div class="question-card">
                    <div class="question-number">
                        Question <asp:Label ID="lblCurrentQ" runat="server" /> of <asp:Label ID="lblTotalQ" runat="server" />
                    </div>
                    <div class="question-text">
                        <asp:Label ID="lblQuestion" runat="server" />
                    </div>

                    <div class="options-grid">
                        <asp:Button ID="btnOpt1" runat="server" CssClass="option-btn" OnClick="btnOption_Click" />
                        <asp:Button ID="btnOpt2" runat="server" CssClass="option-btn" OnClick="btnOption_Click" />
                        <asp:Button ID="btnOpt3" runat="server" CssClass="option-btn" OnClick="btnOption_Click" />
                        <asp:Button ID="btnOpt4" runat="server" CssClass="option-btn" OnClick="btnOption_Click" />
                    </div>

                    <asp:Panel ID="pnlFeedback" runat="server" Visible="false">
                        <div class="feedback-msg">
                            <asp:Label ID="lblFeedback" runat="server" />
                        </div>
                    </asp:Panel>

                    <asp:Button ID="btnNext" runat="server"
                        Text="Next Question →"
                        CssClass="btn-next"
                        OnClick="btnNext_Click"
                        Visible="false" />

                    <asp:Button ID="btnPause" runat="server"
                        Text="⏸️ Save & Continue Later"
                        CssClass="btn-pause"
                        OnClick="btnPause_Click"
                        CausesValidation="false" />
                </div>

            </asp:Panel>

            <!-- Result Panel -->
            <asp:Panel ID="pnlResult" runat="server" Visible="false">
                <div class="result-card">
                    <div class="result-emoji">🎉</div>
                    <div class="result-score">
                        <asp:Label ID="lblFinalScore" runat="server" />
                    </div>
                    <div class="result-percent">
                        <asp:Label ID="lblPercent" runat="server" />
                    </div>
                    <div class="result-grade">
                        <asp:Label ID="lblResultMessage" runat="server" />
                    </div>
                    <div class="result-actions">
                        <a href="MemberDashboard.aspx" class="btn-dashboard">← Dashboard</a>
                        <asp:HyperLink ID="lnkRetry" runat="server" CssClass="btn-retry">🔄 Try Again</asp:HyperLink>
                    </div>
                </div>
            </asp:Panel>

            <!-- Paused Panel -->
            <asp:Panel ID="pnlPaused" runat="server" Visible="false">
                <div class="paused-card">
                    <div style="font-size:70px; margin-bottom:15px;">⏸️</div>
                    <h3>Quiz Paused!</h3>
                    <p>Your progress has been saved.<br />You can resume anytime from your dashboard.</p>
                    <div class="result-actions">
                        <a href="MemberDashboard.aspx" class="btn-dashboard">← Dashboard</a>
                        <asp:HyperLink ID="lnkResume" runat="server" CssClass="btn-retry">▶️ Resume Now</asp:HyperLink>
                    </div>
                </div>
            </asp:Panel>

        </div>
    </div>
</asp:Content>