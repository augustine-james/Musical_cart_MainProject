using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Admin
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            string selAdmin = "select * from tbl_admin where admin_email='" + txtadminemail.Text + "'";
            DataTable dtAdmin = new DataTable();
            SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            adpAdmin.Fill(dtAdmin);

            string selSeller = "select * from tbl_seller where seller_email='" + txtadminemail.Text + "'";
            DataTable dtseller = new DataTable();
            SqlDataAdapter adpseller = new SqlDataAdapter(selSeller, con);
            adpseller.Fill(dtseller);

            string selUser = "select * from tbl_user where user_email='" + txtadminemail.Text + "'";
            DataTable dtUser = new DataTable();
            SqlDataAdapter adpUser = new SqlDataAdapter(selUser, con);
            adpUser.Fill(dtUser);

            if (dtAdmin.Rows.Count > 0 || dtseller.Rows.Count > 0 || dtUser.Rows.Count > 0)
            {
                //lbladminemailcheck.Text = "E-mail id was already taken";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('E-mail id was already taken');", true);

                txtadminemail.Text = "";
                txtadminpassword.Text = "";
                txtadminregconfirm.Text = "";
            }
            else
            {
                string insQry = "insert into tbl_Admin(Admin_name,Admin_contact,Admin_email,Admin_password)values('" + txtadminname.Text + "','" + txtadmincontact.Text + "','" + txtadminemail.Text + "','" + txtadminpassword.Text + "')";
                SqlCommand cmd = new SqlCommand(insQry, con);
                cmd.ExecuteNonQuery();
                txtadminname.Text = "";
                txtadmincontact.Text = "";
                txtadminemail.Text = "";
                txtadminpassword.Text = "";
                txtadminregconfirm.Text = "";
                Response.Redirect ( "../Guest/Login.aspx");
            }
        }
        protected void btncancel_Click(object sender, EventArgs e)
        {
            txtadminname.Text = "";
            txtadmincontact.Text = "";
            txtadminemail.Text = "";
            txtadminpassword.Text = "";
            txtadminregconfirm.Text = "";
        }

    

        protected void txtadminemail_TextChanged(object sender, EventArgs e)
        {
            //    string selAdmin = "select * from tbl_admin where admin_email='" + txtadminemail.Text + "'";
            //    DataTable dtAdmin = new DataTable();
            //    SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            //    adpAdmin.Fill(dtAdmin);

            //    string selSeller = "select * from tbl_seller where seller_email='" + txtadminemail.Text + "'";
            //    DataTable dtseller = new DataTable();
            //    SqlDataAdapter adpseller = new SqlDataAdapter(selSeller, con);
            //    adpseller.Fill(dtseller);

            //    string selUser = "select * from tbl_user where user_email='" + txtadminemail.Text + "'";
            //    DataTable dtUser = new DataTable();
            //    SqlDataAdapter adpUser = new SqlDataAdapter(selUser, con);
            //    adpUser.Fill(dtUser);

            //    if (dtAdmin.Rows.Count > 0 || dtseller.Rows.Count > 0 || dtUser.Rows.Count > 0)
            //    {
            //        lbladminemailcheck.Text = "E-mail id was already taken";
            //    }
            //    else
            //    {
            //        lbladminemailcheck.Text = "";
            //    }
        }
    }
}