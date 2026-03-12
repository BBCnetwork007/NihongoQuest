using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Member
{
    public partial class Progress : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Login.aspx");

            if (!IsPostBack)
            {
                LoadStats();
                LoadLessonProgress();
                LoadFullHistory();
            }
        }

        private void LoadStats()
        {
            string userID = Session["UserID"].ToString();

            // Total quizzes
            object total = db.ExecuteScalar(
                "SELECT COUNT(*) FROM QuizResults WHERE UserID = @UID",
                new SqlParameter[] { new SqlParameter("@UID", userID) });
            lblTotalQuizzes.Text = total.ToString();

            // Average score
            object avg = db.ExecuteScalar(
                "SELECT AVG(CAST(Score AS FLOAT) / CAST(TotalQuestions AS FLOAT) * 100) FROM QuizResults WHERE UserID = @UID",
                new SqlParameter[] { new SqlParameter("@UID", userID) });
            lblAvgScore.Text = avg != DBNull.Value && avg != null
                ? Math.Round(Convert.ToDouble(avg), 1) + "%"
                : "0%";

            // Best score
            object best = db.ExecuteScalar(
                "SELECT MAX(CAST(Score AS FLOAT) / CAST(TotalQuestions AS FLOAT) * 100) FROM QuizResults WHERE UserID = @UID",
                new SqlParameter[] { new SqlParameter("@UID", userID) });
            lblBestScore.Text = best != DBNull.Value && best != null
                ? Math.Round(Convert.ToDouble(best), 1) + "%"
                : "0%";

            // Lessons attempted
            object lessons = db.ExecuteScalar(
                "SELECT COUNT(DISTINCT LessonID) FROM QuizResults WHERE UserID = @UID",
                new SqlParameter[] { new SqlParameter("@UID", userID) });
            lblLessonsAttempted.Text = lessons.ToString();
        }

        private void LoadLessonProgress()
        {
            string userID = Session["UserID"].ToString();
            string query = @"
                SELECT 
                    L.Title,
                    COUNT(QR.ResultID) AS Attempts,
                    ROUND(MAX(CAST(QR.Score AS FLOAT) / CAST(QR.TotalQuestions AS FLOAT) * 100), 1) AS BestScore,
                    ROUND(AVG(CAST(QR.Score AS FLOAT) / CAST(QR.TotalQuestions AS FLOAT) * 100), 1) AS AvgScore
                FROM Lessons L
                LEFT JOIN QuizResults QR ON L.LessonID = QR.LessonID AND QR.UserID = @UID
                WHERE QR.ResultID IS NOT NULL
                GROUP BY L.LessonID, L.Title
                ORDER BY L.LessonID";

            SqlParameter[] parameters = {
                new SqlParameter("@UID", userID)
            };

            DataTable dt = db.ExecuteQuery(query, parameters);

            if (dt.Rows.Count == 0)
            {
                pnlNoLesson.Visible = true;
                rptLessonProgress.Visible = false;
            }
            else
            {
                rptLessonProgress.DataSource = dt;
                rptLessonProgress.DataBind();
            }
        }

        private void LoadFullHistory()
        {
            string userID = Session["UserID"].ToString();
            string query = @"
                SELECT L.Title AS LessonTitle, QR.Score, QR.TotalQuestions, QR.TakenAt
                FROM QuizResults QR
                JOIN Lessons L ON QR.LessonID = L.LessonID
                WHERE QR.UserID = @UID
                ORDER BY QR.TakenAt DESC";

            SqlParameter[] parameters = {
                new SqlParameter("@UID", userID)
            };

            DataTable dt = db.ExecuteQuery(query, parameters);
            gvHistory.DataSource = dt;
            gvHistory.DataBind();
        }

        public string GetBarColor(double score)
        {
            if (score >= 70) return "good";
            if (score >= 50) return "medium";
            return "";
        }

        public string GetGrade(double percent)
        {
            if (percent >= 90) return "🌟 Excellent";
            if (percent >= 70) return "👍 Good";
            if (percent >= 50) return "💪 Average";
            return "📖 Keep Trying";
        }
    }
}