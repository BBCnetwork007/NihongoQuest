using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Admin
{
    public partial class ManageVocab : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Login.aspx");

            if (!IsPostBack)
            {
                LoadLessons();
                LoadVocab("", "0");
            }
        }

        private void LoadLessons()
        {
            DataTable dt = db.ExecuteQuery("SELECT LessonID, Title FROM Lessons ORDER BY LessonID", null);

            // Add dropdown
            ddlLesson.DataSource = dt;
            ddlLesson.DataTextField = "Title";
            ddlLesson.DataValueField = "LessonID";
            ddlLesson.DataBind();

            // Filter dropdown
            ddlFilter.Items.Clear();
            ddlFilter.Items.Add(new System.Web.UI.WebControls.ListItem("All Lessons", "0"));
            ddlFilter.DataSource = dt;
            ddlFilter.DataTextField = "Title";
            ddlFilter.DataValueField = "LessonID";
            ddlFilter.DataBind();

            // Edit dropdown
            ddlEditLesson.DataSource = dt;
            ddlEditLesson.DataTextField = "Title";
            ddlEditLesson.DataValueField = "LessonID";
            ddlEditLesson.DataBind();
        }

        private void LoadVocab(string keyword, string lessonID)
        {
            string query = @"SELECT V.VocabID, L.Title AS LessonTitle, V.Japanese, 
                            V.Romaji, V.English, V.Category
                            FROM Vocabulary V
                            JOIN Lessons L ON V.LessonID = L.LessonID
                            WHERE 1=1";

            System.Collections.Generic.List<SqlParameter> paramList =
                new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrEmpty(keyword))
            {
                query += @" AND (V.Japanese LIKE @kw OR V.Romaji LIKE @kw OR V.English LIKE @kw)";
                paramList.Add(new SqlParameter("@kw", "%" + keyword + "%"));
            }

            if (lessonID != "0" && !string.IsNullOrEmpty(lessonID))
            {
                query += " AND V.LessonID = @LID";
                paramList.Add(new SqlParameter("@LID", lessonID));
            }

            query += " ORDER BY V.LessonID, V.VocabID";

            DataTable dt = db.ExecuteQuery(query, paramList.ToArray());
            rptVocab.DataSource = dt;
            rptVocab.DataBind();
            lblCount.Text = dt.Rows.Count.ToString();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string query = @"INSERT INTO Vocabulary (LessonID, Japanese, Romaji, English, Category)
                                VALUES (@LID, @Jap, @Rom, @Eng, @Cat)";
                SqlParameter[] parameters = {
                    new SqlParameter("@LID", ddlLesson.SelectedValue),
                    new SqlParameter("@Jap", txtJapanese.Text.Trim()),
                    new SqlParameter("@Rom", txtRomaji.Text.Trim()),
                    new SqlParameter("@Eng", txtEnglish.Text.Trim()),
                    new SqlParameter("@Cat", txtCategory.Text.Trim())
                };
                db.ExecuteNonQuery(query, parameters);

                txtJapanese.Text = "";
                txtRomaji.Text = "";
                txtEnglish.Text = "";
                txtCategory.Text = "";

                pnlSuccess.Visible = true;
                lblSuccess.Text = "✅ Vocabulary added successfully!";
                pnlError.Visible = false;

                LoadLessons();
                LoadVocab("", "0");
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                lblError.Text = "❌ Error: " + ex.Message;
                pnlSuccess.Visible = false;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadLessons();
            LoadVocab(txtSearch.Text.Trim(), ddlFilter.SelectedValue);
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadLessons();
            ddlFilter.SelectedIndex = 0;
            LoadVocab("", "0");
        }

        protected void rptVocab_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            string vocabID = e.CommandArgument.ToString();

            if (e.CommandName == "Delete")
            {
                db.ExecuteNonQuery("DELETE FROM Vocabulary WHERE VocabID = @ID",
                    new SqlParameter[] { new SqlParameter("@ID", vocabID) });

                pnlSuccess.Visible = true;
                lblSuccess.Text = "✅ Vocabulary deleted!";
                pnlError.Visible = false;
                LoadLessons();
                LoadVocab(txtSearch.Text.Trim(), ddlFilter.SelectedValue);
            }
            else if (e.CommandName == "Edit")
            {
                string query = "SELECT * FROM Vocabulary WHERE VocabID = @ID";
                DataTable dt = db.ExecuteQuery(query,
                    new SqlParameter[] { new SqlParameter("@ID", vocabID) });

                if (dt.Rows.Count > 0)
                {
                    hfEditID.Value = vocabID;
                    txtEditJapanese.Text = dt.Rows[0]["Japanese"].ToString();
                    txtEditRomaji.Text = dt.Rows[0]["Romaji"].ToString();
                    txtEditEnglish.Text = dt.Rows[0]["English"].ToString();
                    txtEditCategory.Text = dt.Rows[0]["Category"].ToString();
                    ddlEditLesson.SelectedValue = dt.Rows[0]["LessonID"].ToString();
                    pnlEdit.Visible = true;
                }

                LoadLessons();
                LoadVocab(txtSearch.Text.Trim(), ddlFilter.SelectedValue);
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                string query = @"UPDATE Vocabulary SET 
                                LessonID = @LID, Japanese = @Jap,
                                Romaji = @Rom, English = @Eng, Category = @Cat
                                WHERE VocabID = @ID";
                SqlParameter[] parameters = {
                    new SqlParameter("@LID", ddlEditLesson.SelectedValue),
                    new SqlParameter("@Jap", txtEditJapanese.Text.Trim()),
                    new SqlParameter("@Rom", txtEditRomaji.Text.Trim()),
                    new SqlParameter("@Eng", txtEditEnglish.Text.Trim()),
                    new SqlParameter("@Cat", txtEditCategory.Text.Trim()),
                    new SqlParameter("@ID", hfEditID.Value)
                };
                db.ExecuteNonQuery(query, parameters);

                pnlEdit.Visible = false;
                pnlSuccess.Visible = true;
                lblSuccess.Text = "✅ Vocabulary updated successfully!";
                pnlError.Visible = false;

                LoadLessons();
                LoadVocab(txtSearch.Text.Trim(), ddlFilter.SelectedValue);
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                lblError.Text = "❌ Error: " + ex.Message;
                pnlSuccess.Visible = false;
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            pnlEdit.Visible = false;
            LoadLessons();
            LoadVocab(txtSearch.Text.Trim(), ddlFilter.SelectedValue);
        }
    }
}