using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Member
{
    public partial class MemberDashboard : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Login.aspx");
            if (Session["Role"].ToString() == "Admin")
                Response.Redirect("~/Admin/AdminDashboard.aspx");

            if (!IsPostBack)
            {
                lblUsername.Text = Session["Username"].ToString();
                LoadStats();
                LoadRecentResults();
                CheckResumeQuizzes();
            }
        }

        private void LoadStats()
        {
            string userID = Session["UserID"].ToString();

            object quizCount = db.ExecuteScalar(
                "SELECT COUNT(*) FROM QuizResults WHERE UserID = @UID",
                new SqlParameter[] { new SqlParameter("@UID", userID) });
            lblTotalQuizzes.Text = quizCount.ToString();

            object avg = db.ExecuteScalar(
                "SELECT AVG(CAST(Score AS FLOAT) / CAST(TotalQuestions AS FLOAT) * 100) FROM QuizResults WHERE UserID = @UID",
                new SqlParameter[] { new SqlParameter("@UID", userID) });
            lblAvgScore.Text = avg != DBNull.Value && avg != null
                ? Math.Round(Convert.ToDouble(avg), 0) + "%"
                : "0%";

            object lessonCount = db.ExecuteScalar(
                "SELECT COUNT(*) FROM Lessons", null);
            lblLessonsCount.Text = lessonCount.ToString();
        }

        private void LoadRecentResults()
        {
            string userID = Session["UserID"].ToString();
            string query = @"SELECT TOP 5 L.Title, QR.Score, QR.TotalQuestions, QR.TakenAt
                            FROM QuizResults QR
                            JOIN Lessons L ON QR.LessonID = L.LessonID
                            WHERE QR.UserID = @UID
                            ORDER BY QR.TakenAt DESC";
            SqlParameter[] parameters = {
                new SqlParameter("@UID", userID)
            };
            DataTable dt = db.ExecuteQuery(query, parameters);
            gvResults.DataSource = dt;
            gvResults.DataBind();
        }

        private void CheckResumeQuizzes()
        {
            string userID = Session["UserID"].ToString();
            string query = "SELECT LessonID FROM QuizProgress WHERE UserID = @UID";
            SqlParameter[] parameters = {
                new SqlParameter("@UID", userID)
            };
            DataTable dt = db.ExecuteQuery(query, parameters);

            foreach (DataRow row in dt.Rows)
            {
                int lessonID = Convert.ToInt32(row["LessonID"]);
                if (lessonID == 1) pnlResume1.Visible = true;
                if (lessonID == 2) pnlResume2.Visible = true;
                if (lessonID == 3) pnlResume3.Visible = true;
            }
        }
    }
}