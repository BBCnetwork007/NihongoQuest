using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Member
{
    public partial class Lesson : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Login.aspx");

            if (!IsPostBack)
            {
                string lessonID = Request.QueryString["id"];
                if (string.IsNullOrEmpty(lessonID))
                    Response.Redirect("~/Member/MemberDashboard.aspx");

                LoadLesson(lessonID);
                LoadVocabulary(lessonID);
                lnkQuiz.NavigateUrl = "Quiz.aspx?id=" + lessonID;
            }
        }

        private void LoadLesson(string lessonID)
        {
            string query = "SELECT Title, Description FROM Lessons WHERE LessonID = @LessonID";
            SqlParameter[] parameters = {
                new SqlParameter("@LessonID", lessonID)
            };
            DataTable dt = db.ExecuteQuery(query, parameters);
            if (dt.Rows.Count > 0)
            {
                lblLessonTitle.Text = dt.Rows[0]["Title"].ToString();
                lblLessonDesc.Text = dt.Rows[0]["Description"].ToString();
            }
        }

        private void LoadVocabulary(string lessonID)
        {
            string query = "SELECT Japanese, Romaji, English FROM Vocabulary WHERE LessonID = @LessonID";
            SqlParameter[] parameters = {
                new SqlParameter("@LessonID", lessonID)
            };
            DataTable dt = db.ExecuteQuery(query, parameters);
            rptVocab.DataSource = dt;
            rptVocab.DataBind();
            lblCardCount.Text = dt.Rows.Count.ToString();
        }
    }
}