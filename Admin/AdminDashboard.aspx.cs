using System;

namespace NihongoQuest.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Login.aspx");
            if (Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Member/MemberDashboard.aspx");

            if (!IsPostBack)
            {
                lblAdmin.Text = Session["Username"].ToString();
                LoadStats();
            }
        }

        private void LoadStats()
        {
            lblTotalUsers.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Users", null).ToString();
            lblTotalLessons.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Lessons", null).ToString();
            lblTotalVocab.Text = db.ExecuteScalar("SELECT COUNT(*) FROM Vocabulary", null).ToString();
            lblTotalQuizzes.Text = db.ExecuteScalar("SELECT COUNT(*) FROM QuizResults", null).ToString();
        }
    }
}