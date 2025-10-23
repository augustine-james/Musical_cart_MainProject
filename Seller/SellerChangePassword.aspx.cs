using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Seller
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
            string selSeller = "select * from tbl_seller where seller_password='" + txtsellerpwd.Text + "' and seller_id='" + Session["sellerid"] + "'";
            DataTable dtSeller = new DataTable();
            SqlDataAdapter adpSeller = new SqlDataAdapter(selSeller, con);
            adpSeller.Fill(dtSeller);
            if (dtSeller.Rows.Count > 0)
            {
                if (txtsellernewpwd.Text == txtsellercnfmpwd.Text)
                {
                    string up = "update tbl_seller set seller_password='" + txtsellernewpwd.Text + "' where seller_id='" + Session["sellerid"] + "'";
                    SqlCommand cmd = new SqlCommand(up, con);
                    cmd.ExecuteNonQuery();
                    lblpass.Text = "Password Changed Succesfully.";
                }
                else
                {
                    lblsellerpwdmsg.Text = "The Password are not matching";
                }
            }
            else
            {
                lblsellerpwdmsg.Text = "The current Password was incorrect!!";
            }
        }

        protected void txtuserpwdcancel_Click(object sender, EventArgs e)
        {
            txtsellercnfmpwd.Text = "";
            txtsellernewpwd.Text = "";
            txtsellerpwd.Text = "";
        }
    }
}