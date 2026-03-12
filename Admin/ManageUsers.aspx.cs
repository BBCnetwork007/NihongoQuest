using System;
using System.Data;
using System.Data.SqlClient;

namespace NihongoQuest.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) Response.Redirect("~/Login.aspx");
            if (Session["Role"].ToString() != "Admin")
                Response.Redirect("~/Member/MemberDashboard.aspx");

            if (!IsPostBack)
                LoadUsers();
        }

        private void LoadUsers()
        {
            string query = @"SELECT UserID, Username, Email, Role, IsActive, CreatedAt 
                            FROM Users ORDER BY CreatedAt DESC";
            DataTable dt = db.ExecuteQuery(query, null);
            gvUsers.DataSource = dt;
            gvUsers.DataBind();
        }

        protected void gvUsers_RowCommand(object sender,
            System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ToggleUser")
            {
                string[] args = e.CommandArgument.ToString().Split(',');
                int userID = int.Parse(args[0]);
                int isActive = int.Parse(args[1]);
                int newStatus = isActive == 1 ? 0 : 1;

                string query = "UPDATE Users SET IsActive = @IsActive WHERE UserID = @UserID";
                SqlParameter[] parameters = {
                    new SqlParameter("@IsActive", newStatus),
                    new SqlParameter("@UserID", userID)
                };
                db.ExecuteNonQuery(query, parameters);

                pnlSuccessMain.Visible = true;
                lblSuccessMain.Text = newStatus == 1 ? "✅ User activated!" : "🚫 User banned!";
                LoadUsers();
            }
            else if (e.CommandName == "EditUser")
            {
                int userID = int.Parse(e.CommandArgument.ToString());

                string query = "SELECT UserID, Username, Email, Role FROM Users WHERE UserID = @UserID";
                SqlParameter[] parameters = { new SqlParameter("@UserID", userID) };
                DataTable dt = db.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    hfUserID.Value = userID.ToString();
                    txtUsername.Text = dt.Rows[0]["Username"].ToString();
                    txtEmail.Text = dt.Rows[0]["Email"].ToString();
                    ddlRole.SelectedValue = dt.Rows[0]["Role"].ToString();
                    txtNewPassword.Text = "";
                    pnlEditForm.Visible = true;
                    pnlSuccessMain.Visible = false;
                }
            }
            else if (e.CommandName == "DeleteUser")
            {
                int userID = int.Parse(e.CommandArgument.ToString());

                // Prevent deleting own account
                if (userID.ToString() == Session["UserID"].ToString())
                {
                    pnlSuccessMain.Visible = true;
                    lblSuccessMain.Text = "❌ You cannot delete your own account!";
                    return;
                }

                // Delete quiz results first (foreign key)
                db.ExecuteNonQuery("DELETE FROM QuizResults WHERE UserID = @UserID",
                    new SqlParameter[] { new SqlParameter("@UserID", userID) });

                // Delete user
                db.ExecuteNonQuery("DELETE FROM Users WHERE UserID = @UserID",
                    new SqlParameter[] { new SqlParameter("@UserID", userID) });

                pnlSuccessMain.Visible = true;
                lblSuccessMain.Text = "✅ User deleted successfully!";
                LoadUsers();
            }
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            int userID = int.Parse(hfUserID.Value);
            string username = txtUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string role = ddlRole.SelectedValue;
            string newPassword = txtNewPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(email))
            {
                pnlError.Visible = true;
                lblError.Text = "Username and Email are required.";
                return;
            }

            try
            {
                if (!string.IsNullOrEmpty(newPassword))
                {
                    // Update with new password
                    string hashedPassword = db.HashPassword(newPassword);
                    string query = @"UPDATE Users SET 
                                    Username = @Username, 
                                    Email = @Email, 
                                    Role = @Role,
                                    PasswordHash = @Password
                                    WHERE UserID = @UserID";
                    SqlParameter[] parameters = {
                        new SqlParameter("@Username", username),
                        new SqlParameter("@Email", email),
                        new SqlParameter("@Role", role),
                        new SqlParameter("@Password", hashedPassword),
                        new SqlParameter("@UserID", userID)
                    };
                    db.ExecuteNonQuery(query, parameters);
                }
                else
                {
                    // Update without changing password
                    string query = @"UPDATE Users SET 
                                    Username = @Username, 
                                    Email = @Email, 
                                    Role = @Role
                                    WHERE UserID = @UserID";
                    SqlParameter[] parameters = {
                        new SqlParameter("@Username", username),
                        new SqlParameter("@Email", email),
                        new SqlParameter("@Role", role),
                        new SqlParameter("@UserID", userID)
                    };
                    db.ExecuteNonQuery(query, parameters);
                }

                pnlEditForm.Visible = false;
                pnlSuccessMain.Visible = true;
                lblSuccessMain.Text = "✅ User updated successfully!";
                LoadUsers();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627)
                {
                    pnlError.Visible = true;
                    lblError.Text = "Username or Email already exists.";
                }
                else
                {
                    pnlError.Visible = true;
                    lblError.Text = "An error occurred. Please try again.";
                }
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            pnlEditForm.Visible = false;
            pnlError.Visible = false;
            pnlSuccess.Visible = false;
        }
    }
}