using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.User
{
    public partial class WebForm7 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
            }
        }
        protected void txtuserpwdsave_Click(object sender, EventArgs e)
        {
            string selUser = "select * from tbl_user where user_password='" + txtuserpwd.Text + "' and user_id='" + Session["userid"] + "'";
            DataTable dtuser = new DataTable();
            SqlDataAdapter adpuser = new SqlDataAdapter(selUser, con);
            adpuser.Fill(dtuser);
            if (dtuser.Rows.Count > 0)
            {
                if (txtusernewpwd.Text == txtusercnfmpwd.Text)
                {
                    string up = "update tbl_user set user_password='" + txtusernewpwd.Text + "' where user_id='" + Session["userid"] + "'";
                    SqlCommand cmd = new SqlCommand(up, con);
                    cmd.ExecuteNonQuery();
                    lblpass.Text = "Password changed succesfully";
                }
                else
                {
                    lbluserpwdmsg.Text = "The Passworda are not matching";
                }
            }
            else
            {
                lbluserpwdmsg.Text = "The current Password was incorrect!!";
            }

        }

        protected void txtuserpwdcancel_Click(object sender, EventArgs e)
        {
            txtuserpwd.Text = "";
            txtusernewpwd.Text = "";
            txtusercnfmpwd.Text = "";
        }
    }
}