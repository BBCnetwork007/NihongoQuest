using System;
using System.Web.UI;

namespace NihongoQuest
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UpdateNavbar();
            }
        }

        private void UpdateNavbar()
        {
            if (Session["UserID"] != null)
            {
                pnlGuest.Visible = false;
                if (Session["Role"].ToString() == "Admin")
                {
                    pnlAdmin.Visible = true;
                    pnlMember.Visible = false;
                }
                else
                {
                    pnlMember.Visible = true;
                    pnlAdmin.Visible = false;
                }
            }
            else
            {
                pnlGuest.Visible = true;
                pnlMember.Visible = false;
                pnlAdmin.Visible = false;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Default.aspx");
        }
    }
}