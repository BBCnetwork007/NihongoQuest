using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest
{
    public partial class CoursePreview : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Show correct CTA based on login status
                if (Session["UserID"] != null)
                {
                    pnlGuestCTA.Visible = false;
                    pnlMemberCTA.Visible = true;
                    pnlLocked.Visible = false;
                }

                LoadPreview();
            }
        }

        private void LoadPreview()
        {
            // Load first 10 Hiragana characters for preview
            string query = @"SELECT TOP 10 Japanese, Romaji 
                            FROM Vocabulary 
                            WHERE LessonID = 1 
                            ORDER BY VocabID";
            DataTable dt = db.ExecuteQuery(query, null);
            rptPreview.DataSource = dt;
            rptPreview.DataBind();
        }
    }
}