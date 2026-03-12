using System;
using System.Data;
using System.Data.SqlClient;
using WebGrease.Activities;

namespace NihongoQuest
{
    public partial class Login : System.Web.UI.Page
    {
        DatabaseHelper db = new DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
                Response.Redirect("~/Default.aspx");
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                ShowError("Please enter both username and password.");
                return;
            }

            string hashedPassword = db.HashPassword(password);

            string query = @"SELECT UserID, Username, Role, IsActive 
                            FROM Users 
                            WHERE Username = @Username 
                            AND PasswordHash = @Password";

            SqlParameter[] parameters = {
                new SqlParameter("@Username", username),
                new SqlParameter("@Password", hashedPassword)
            };

            DataTable dt = db.ExecuteQuery(query, parameters);

            if (dt.Rows.Count == 1)
            {
                DataRow user = dt.Rows[0];

                if (Convert.ToInt32(user["IsActive"]) == 0)
                {
                    ShowError("Your account has been disabled. Please contact admin.");
                    return;
                }

                Session["UserID"] = user["UserID"].ToString();
                Session["Username"] = user["Username"].ToString();
                Session["Role"] = user["Role"].ToString();

                if (user["Role"].ToString() == "Admin")
                    Response.Redirect("~/Admin/AdminDashboard.aspx");
                else
                    Response.Redirect("~/Member/MemberDashboard.aspx");
            }
            else
            {
                ShowError("Invalid username or password. Please try again.");
            }
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            lblError.Text = message;
        }
    }
}