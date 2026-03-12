using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Member
{
    public partial class Quiz : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Login.aspx");

            if (!IsPostBack)
            {
                string lessonID = Request.QueryString["id"];
                string resume = Request.QueryString["resume"];

                if (string.IsNullOrEmpty(lessonID))
                    Response.Redirect("~/Member/MemberDashboard.aspx");

                // Load lesson title
                string lessonQuery = "SELECT Title FROM Lessons WHERE LessonID = @LessonID";
                SqlParameter[] lp = { new SqlParameter("@LessonID", lessonID) };
                DataTable lt = db.ExecuteQuery(lessonQuery, lp);
                if (lt.Rows.Count > 0)
                    lblLessonTitle.Text = lt.Rows[0]["Title"].ToString();

                // Load all questions into session
                string query = @"SELECT QuestionID, QuestionText, CorrectAnswer,
                                Option1, Option2, Option3, Option4
                                FROM QuizQuestions WHERE LessonID = @LessonID";
                SqlParameter[] qp = { new SqlParameter("@LessonID", lessonID) };
                DataTable dt = db.ExecuteQuery(query, qp);
                Session["QuizQuestions"] = dt;
                Session["LessonID"] = lessonID;

                if (resume == "1")
                {
                    // Load saved progress from DB
                    string userID = Session["UserID"].ToString();
                    string progressQuery = @"SELECT CurrentIndex, CurrentScore 
                                           FROM QuizProgress 
                                           WHERE UserID = @UID AND LessonID = @LID";
                    SqlParameter[] pp = {
                        new SqlParameter("@UID", userID),
                        new SqlParameter("@LID", lessonID)
                    };
                    DataTable progress = db.ExecuteQuery(progressQuery, pp);

                    if (progress.Rows.Count > 0)
                    {
                        Session["QuizIndex"] = Convert.ToInt32(progress.Rows[0]["CurrentIndex"]);
                        Session["QuizScore"] = Convert.ToInt32(progress.Rows[0]["CurrentScore"]);
                        pnlSavedBanner.Visible = true;
                        lblSavedQ.Text = ((int)Session["QuizIndex"] + 1).ToString();
                    }
                    else
                    {
                        Session["QuizIndex"] = 0;
                        Session["QuizScore"] = 0;
                    }
                }
                else
                {
                    // Fresh start — clear any saved progress
                    Session["QuizIndex"] = 0;
                    Session["QuizScore"] = 0;
                    DeleteSavedProgress(lessonID);
                }

                LoadQuestion();
            }
        }

        private void LoadQuestion()
        {
            DataTable dt = (DataTable)Session["QuizQuestions"];
            int index = (int)Session["QuizIndex"];

            if (dt == null || dt.Rows.Count == 0)
            {
                ShowNoQuestions();
                return;
            }

            lblTotal.Text = dt.Rows.Count.ToString();
            lblCurrent.Text = (index + 1).ToString();

            DataRow row = dt.Rows[index];
            lblQuestion.Text = row["QuestionText"].ToString();

            btnOpt1.Text = row["Option1"].ToString();
            btnOpt2.Text = row["Option2"].ToString();
            btnOpt3.Text = row["Option3"].ToString();
            btnOpt4.Text = row["Option4"].ToString();

            Session["CorrectAnswer"] = row["CorrectAnswer"].ToString();

            int total2 = dt.Rows.Count;
            double pct = Math.Round((double)index / total2 * 100, 0);
            pnlProgressBar.Style["width"] = pct + "%";
            lblCurrentQ.Text = (index + 1).ToString();
            lblTotalQ.Text = total2.ToString();

            pnlFeedback.Visible = false;
            btnNext.Visible = false;
            btnPause.Visible = true;

            btnOpt1.Enabled = true;
            btnOpt2.Enabled = true;
            btnOpt3.Enabled = true;
            btnOpt4.Enabled = true;
        }

        protected void btnOption_Click(object sender, EventArgs e)
        {
            System.Web.UI.WebControls.Button clicked =
                (System.Web.UI.WebControls.Button)sender;
            string selected = clicked.Text;
            string correct = Session["CorrectAnswer"].ToString();

            btnOpt1.Enabled = false;
            btnOpt2.Enabled = false;
            btnOpt3.Enabled = false;
            btnOpt4.Enabled = false;
            btnPause.Visible = false;

            pnlFeedback.Visible = true;

            if (selected == correct)
            {
                Session["QuizScore"] = (int)Session["QuizScore"] + 1;
                lblFeedback.Text = "✅ Correct!";
                pnlFeedback.CssClass = "feedback-msg feedback-correct";
            }
            else
            {
                lblFeedback.Text = "❌ Wrong! Correct answer: " + correct;
                pnlFeedback.CssClass = "feedback-msg feedback-wrong";
            }

            btnNext.Visible = true;
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            DataTable dt = (DataTable)Session["QuizQuestions"];
            int index = (int)Session["QuizIndex"] + 1;
            Session["QuizIndex"] = index;

            if (index >= dt.Rows.Count)
                ShowResult();
            else
                LoadQuestion();
        }

        protected void btnPause_Click(object sender, EventArgs e)
        {
            string lessonID = Session["LessonID"].ToString();
            string userID = Session["UserID"].ToString();
            int currentIndex = (int)Session["QuizIndex"];
            int currentScore = (int)Session["QuizScore"];

            // Save progress to DB
            SaveProgress(userID, lessonID, currentIndex, currentScore);

            // Show paused panel
            pnlQuiz.Visible = false;
            pnlPaused.Visible = true;
            lnkResume.NavigateUrl = "Quiz.aspx?id=" + lessonID + "&resume=1";
        }

        private void SaveProgress(string userID, string lessonID, int index, int score)
        {
            // Delete existing progress first
            DeleteSavedProgress(lessonID);

            // Insert new progress
            string query = @"INSERT INTO QuizProgress (UserID, LessonID, CurrentIndex, CurrentScore)
                            VALUES (@UID, @LID, @Index, @Score)";
            SqlParameter[] parameters = {
                new SqlParameter("@UID", userID),
                new SqlParameter("@LID", lessonID),
                new SqlParameter("@Index", index),
                new SqlParameter("@Score", score)
            };
            db.ExecuteNonQuery(query, parameters);
        }

        private void DeleteSavedProgress(string lessonID)
        {
            string userID = Session["UserID"].ToString();
            string query = "DELETE FROM QuizProgress WHERE UserID = @UID AND LessonID = @LID";
            SqlParameter[] parameters = {
                new SqlParameter("@UID", userID),
                new SqlParameter("@LID", lessonID)
            };
            db.ExecuteNonQuery(query, parameters);
        }

        private void ShowResult()
        {
            pnlQuiz.Visible = false;
            pnlResult.Visible = true;

            int score = (int)Session["QuizScore"];
            DataTable dt = (DataTable)Session["QuizQuestions"];
            int total = dt.Rows.Count;
            string lessonID = Session["LessonID"].ToString();
            string userID = Session["UserID"].ToString();

            string query = @"INSERT INTO QuizResults (UserID, LessonID, Score, TotalQuestions)
                    VALUES (@UserID, @LessonID, @Score, @Total)";
            SqlParameter[] parameters = {
        new SqlParameter("@UserID", userID),
        new SqlParameter("@LessonID", lessonID),
        new SqlParameter("@Score", score),
        new SqlParameter("@Total", total)
    };
            db.ExecuteNonQuery(query, parameters);

            DeleteSavedProgress(lessonID);

            double percent = Math.Round((double)score / total * 100, 1);
            lblFinalScore.Text = score + "/" + total;
            lblPercent.Text = percent + "%";
            lblResultMessage.Text = GetGrade(percent);
            lnkRetry.NavigateUrl = "Quiz.aspx?id=" + lessonID;
        }

        private string GetGrade(double percent)
        {
            if (percent >= 90) return "Excellent! 🌟";
            if (percent >= 70) return "Good Job! 👍";
            if (percent >= 50) return "Keep Practicing! 💪";
            return "Don't give up! 頑張って！";
        }

        private void ShowNoQuestions()
        {
            pnlQuiz.Visible = false;
            pnlResult.Visible = true;
            lblFinalScore.Text = "No Questions";
            lblResultMessage.Text = "This quiz has no questions yet.";
        }
    }
}