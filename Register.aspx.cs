using System;
using System.Data.SqlClient;
using WebGrease.Activities;

namespace NihongoQuest
{
    public partial class Register : System.Web.UI.Page
    {
        DatabaseHelper db = new DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
                Response.Redirect("~/Default.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) ||
                string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(password))
            {
                ShowError("All fields are required.");
                return;
            }

            if (password.Length < 6)
            {
                ShowError("Password must be at least 6 characters.");
                return;
            }

            string hashedPassword = db.HashPassword(password);

            try
            {
                string query = @"INSERT INTO Users 
                                (Username, Email, PasswordHash, Role, IsActive) 
                                VALUES (@Username, @Email, @Password, 'Learner', 1)";

                SqlParameter[] parameters = {
                    new SqlParameter("@Username", username),
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Password", hashedPassword)
                };

                db.ExecuteNonQuery(query, parameters);

                txtUsername.Text = "";
                txtEmail.Text = "";
                txtPassword.Text = "";
                txtConfirmPassword.Text = "";

                ShowSuccess("Account created successfully! You can now login.");
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627)
                    ShowError("Username or Email already exists.");
                else
                    ShowError("An error occurred. Please try again.");
            }
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            pnlSuccess.Visible = false;
            lblError.Text = message;
        }

        private void ShowSuccess(string message)
        {
            pnlSuccess.Visible = true;
            pnlError.Visible = false;
            lblSuccess.Text = message;
        }
    }
}