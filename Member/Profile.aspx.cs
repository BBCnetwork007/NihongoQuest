using System;
using System.Data.SqlClient;
using System.IO;
using System.Web;

namespace NihongoQuest.Member
{
    public partial class Profile : System.Web.UI.Page
    {
        NihongoQuest.DatabaseHelper db = new NihongoQuest.DatabaseHelper();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Login.aspx");

            if (!IsPostBack)
                LoadProfile();
        }

        private void LoadProfile()
        {
            string userID = Session["UserID"].ToString();
            string query = "SELECT Username, Email, CreatedAt, ProfileImage FROM Users WHERE UserID = @UID";
            SqlParameter[] parameters = { new SqlParameter("@UID", userID) };
            System.Data.DataTable dt = db.ExecuteQuery(query, parameters);

            if (dt.Rows.Count > 0)
            {
                txtUsername.Text = dt.Rows[0]["Username"].ToString();
                txtEmail.Text = dt.Rows[0]["Email"].ToString();
                lblUsername.Text = dt.Rows[0]["Username"].ToString();
                lblEmail.Text = dt.Rows[0]["Email"].ToString();
                lblJoined.Text = Convert.ToDateTime(dt.Rows[0]["CreatedAt"]).ToString("dd MMM yyyy");

                string profileImage = dt.Rows[0]["ProfileImage"].ToString();
                if (!string.IsNullOrEmpty(profileImage))
                {
                    // Hero image
                    imgAvatarHero.ImageUrl = "~/Images/Avatars/" + profileImage;
                    imgAvatarHero.Visible = true;
                    pnlDefaultAvatar.Visible = false;
                    // Preview image
                    imgPreview.ImageUrl = "~/Images/Avatars/" + profileImage;
                    imgPreview.Visible = true;
                    pnlDefaultPreview.Visible = false;
                }
            }
        }

        protected void btnUploadAvatar_Click(object sender, EventArgs e)
        {
            pnlImgSuccess.Visible = false;
            pnlImgError.Visible = false;

            if (!fuAvatar.HasFile)
            {
                pnlImgError.Visible = true;
                lblImgError.Text = "❌ Please select an image file.";
                return;
            }

            string ext = Path.GetExtension(fuAvatar.FileName).ToLower();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".gif")
            {
                pnlImgError.Visible = true;
                lblImgError.Text = "❌ Only JPG, PNG or GIF files allowed.";
                return;
            }

            if (fuAvatar.PostedFile.ContentLength > 2 * 1024 * 1024)
            {
                pnlImgError.Visible = true;
                lblImgError.Text = "❌ File size must be under 2MB.";
                return;
            }

            try
            {
                string userID = Session["UserID"].ToString();
                string fileName = "user_" + userID + "_" + DateTime.Now.Ticks + ext;
                string savePath = Server.MapPath("~/Images/Avatars/") + fileName;
                fuAvatar.SaveAs(savePath);

                // Save filename to DB
                string query = "UPDATE Users SET ProfileImage = @Img WHERE UserID = @UID";
                SqlParameter[] parameters = {
                    new SqlParameter("@Img", fileName),
                    new SqlParameter("@UID", userID)
                };
                db.ExecuteNonQuery(query, parameters);

                pnlImgSuccess.Visible = true;
                lblImgSuccess.Text = "✅ Profile picture updated!";

                // Refresh display
                imgAvatarHero.ImageUrl = "~/Images/Avatars/" + fileName;
                imgAvatarHero.Visible = true;
                pnlDefaultAvatar.Visible = false;
                imgPreview.ImageUrl = "~/Images/Avatars/" + fileName;
                imgPreview.Visible = true;
                pnlDefaultPreview.Visible = false;
            }
            catch (Exception ex)
            {
                pnlImgError.Visible = true;
                lblImgError.Text = "❌ Upload failed: " + ex.Message;
            }
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            try
            {
                string userID = Session["UserID"].ToString();
                string query = "UPDATE Users SET Username = @Username, Email = @Email WHERE UserID = @UID";
                SqlParameter[] parameters = {
                    new SqlParameter("@Username", txtUsername.Text.Trim()),
                    new SqlParameter("@Email", txtEmail.Text.Trim()),
                    new SqlParameter("@UID", userID)
                };
                db.ExecuteNonQuery(query, parameters);
                Session["Username"] = txtUsername.Text.Trim();

                pnlSuccess.Visible = true;
                lblSuccess.Text = "✅ Profile updated successfully!";
                pnlError.Visible = false;
                LoadProfile();
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                lblError.Text = "❌ Error: " + ex.Message;
                pnlSuccess.Visible = false;
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            pnlPwdError.Visible = false;
            pnlPwdSuccess.Visible = false;

            if (string.IsNullOrEmpty(txtNewPassword.Text))
            {
                pnlPwdError.Visible = true;
                lblPwdError.Text = "❌ Please enter a new password.";
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                pnlPwdError.Visible = true;
                lblPwdError.Text = "❌ Passwords do not match.";
                return;
            }

            if (txtNewPassword.Text.Length < 6)
            {
                pnlPwdError.Visible = true;
                lblPwdError.Text = "❌ Password must be at least 6 characters.";
                return;
            }

            string userID = Session["UserID"].ToString();
            string currentHash = db.HashPassword(txtCurrentPassword.Text);
            string checkQuery = "SELECT COUNT(*) FROM Users WHERE UserID = @UID AND PasswordHash = @Hash";
            SqlParameter[] checkParams = {
                new SqlParameter("@UID", userID),
                new SqlParameter("@Hash", currentHash)
            };
            object result = db.ExecuteScalar(checkQuery, checkParams);

            if (Convert.ToInt32(result) == 0)
            {
                pnlPwdError.Visible = true;
                lblPwdError.Text = "❌ Current password is incorrect.";
                return;
            }

            string newHash = db.HashPassword(txtNewPassword.Text);
            string updateQuery = "UPDATE Users SET PasswordHash = @Hash WHERE UserID = @UID";
            SqlParameter[] updateParams = {
                new SqlParameter("@Hash", newHash),
                new SqlParameter("@UID", userID)
            };
            db.ExecuteNonQuery(updateQuery, updateParams);

            pnlPwdSuccess.Visible = true;
            lblPwdSuccess.Text = "✅ Password changed successfully!";
            txtCurrentPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}