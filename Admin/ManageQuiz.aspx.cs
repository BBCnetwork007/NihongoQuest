using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Admin
{
    public partial class ManageQuiz : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) Response.Redirect("~/Login.aspx");
            if (Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Member/MemberDashboard.aspx");

            if (!IsPostBack)
            {
                LoadLessons();
                LoadQuestions();
            }
        }

        private void LoadLessons()
        {
            DataTable dt = db.ExecuteQuery("SELECT LessonID, Title FROM Lessons ORDER BY Title", null);
            ddlLesson.DataSource = dt;
            ddlLesson.DataTextField = "Title";
            ddlLesson.DataValueField = "LessonID";
            ddlLesson.DataBind();
        }

        private void LoadQuestions()
        {
            string query = @"SELECT Q.QuestionID, L.Title AS LessonTitle, 
                            Q.QuestionText, Q.CorrectAnswer
                            FROM QuizQuestions Q
                            JOIN Lessons L ON Q.LessonID = L.LessonID
                            ORDER BY L.Title, Q.QuestionID";
            DataTable dt = db.ExecuteQuery(query, null);
            gvQuiz.DataSource = dt;
            gvQuiz.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtQuestion.Text) ||
                string.IsNullOrEmpty(txtCorrect.Text))
            {
                ShowError("Question and correct answer are required.");
                return;
            }

            int questionID = int.Parse(hfQuestionID.Value);

            if (questionID == 0)
            {
                string query = @"INSERT INTO QuizQuestions
                                (LessonID, QuestionText, CorrectAnswer, Option1, Option2, Option3, Option4)
                                VALUES (@LessonID, @Question, @Correct, @Opt1, @Opt2, @Opt3, @Opt4)";
                SqlParameter[] parameters = {
                    new SqlParameter("@LessonID", ddlLesson.SelectedValue),
                    new SqlParameter("@Question", txtQuestion.Text.Trim()),
                    new SqlParameter("@Correct", txtCorrect.Text.Trim()),
                    new SqlParameter("@Opt1", txtOpt1.Text.Trim()),
                    new SqlParameter("@Opt2", txtOpt2.Text.Trim()),
                    new SqlParameter("@Opt3", txtOpt3.Text.Trim()),
                    new SqlParameter("@Opt4", txtOpt4.Text.Trim())
                };
                db.ExecuteNonQuery(query, parameters);
                ShowSuccess("Question added successfully!");
            }
            else
            {
                string query = @"UPDATE QuizQuestions SET
                                LessonID = @LessonID,
                                QuestionText = @Question,
                                CorrectAnswer = @Correct,
                                Option1 = @Opt1,
                                Option2 = @Opt2,
                                Option3 = @Opt3,
                                Option4 = @Opt4
                                WHERE QuestionID = @QuestionID";
                SqlParameter[] parameters = {
                    new SqlParameter("@LessonID", ddlLesson.SelectedValue),
                    new SqlParameter("@Question", txtQuestion.Text.Trim()),
                    new SqlParameter("@Correct", txtCorrect.Text.Trim()),
                    new SqlParameter("@Opt1", txtOpt1.Text.Trim()),
                    new SqlParameter("@Opt2", txtOpt2.Text.Trim()),
                    new SqlParameter("@Opt3", txtOpt3.Text.Trim()),
                    new SqlParameter("@Opt4", txtOpt4.Text.Trim()),
                    new SqlParameter("@QuestionID", questionID)
                };
                db.ExecuteNonQuery(query, parameters);
                ShowSuccess("Question updated successfully!");
            }

            ClearForm();
            LoadQuestions();
        }

        protected void gvQuiz_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int questionID = int.Parse(e.CommandArgument.ToString());

            if (e.CommandName == "DeleteQ")
            {
                db.ExecuteNonQuery("DELETE FROM QuizQuestions WHERE QuestionID = @ID",
                    new SqlParameter[] { new SqlParameter("@ID", questionID) });
                ShowSuccess("Question deleted!");
                LoadQuestions();
            }
            else if (e.CommandName == "EditQ")
            {
                string query = "SELECT * FROM QuizQuestions WHERE QuestionID = @ID";
                DataTable dt = db.ExecuteQuery(query,
                    new SqlParameter[] { new SqlParameter("@ID", questionID) });

                if (dt.Rows.Count > 0)
                {
                    hfQuestionID.Value = questionID.ToString();
                    ddlLesson.SelectedValue = dt.Rows[0]["LessonID"].ToString();
                    txtQuestion.Text = dt.Rows[0]["QuestionText"].ToString();
                    txtCorrect.Text = dt.Rows[0]["CorrectAnswer"].ToString();
                    txtOpt1.Text = dt.Rows[0]["Option1"].ToString();
                    txtOpt2.Text = dt.Rows[0]["Option2"].ToString();
                    txtOpt3.Text = dt.Rows[0]["Option3"].ToString();
                    txtOpt4.Text = dt.Rows[0]["Option4"].ToString();
                    btnSave.Text = "Update Question";
                    btnCancel.Visible = true;
                    formTitle.InnerText = "✏️ Edit Question";
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            hfQuestionID.Value = "0";
            txtQuestion.Text = "";
            txtCorrect.Text = "";
            txtOpt1.Text = "";
            txtOpt2.Text = "";
            txtOpt3.Text = "";
            txtOpt4.Text = "";
            btnSave.Text = "Add Question";
            btnCancel.Visible = false;
            formTitle.InnerText = "➕ Add New Question";
        }

        private void ShowSuccess(string msg)
        {
            pnlSuccess.Visible = true;
            pnlError.Visible = false;
            lblSuccess.Text = msg;
        }

        private void ShowError(string msg)
        {
            pnlError.Visible = true;
            pnlSuccess.Visible = false;
            lblError.Text = msg;
        }
    }
}