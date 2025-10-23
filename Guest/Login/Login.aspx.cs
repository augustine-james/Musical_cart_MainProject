using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Guest.Login
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string selAdmin = "select * from tbl_admin where admin_email='" + txtEmail.Text + "' and admin_password='" + txtPassword.Text + "'";
            DataTable dtAdmin = new DataTable();
            SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            adpAdmin.Fill(dtAdmin);

            string selUser = "select * from tbl_user where user_email='" + txtEmail.Text + "' and user_password='" + txtPassword.Text + "'";
            DataTable dtuser = new DataTable();
            SqlDataAdapter adpuser = new SqlDataAdapter(selUser, con);
            adpuser.Fill(dtuser);

            string selSeller = "select * from tbl_seller where seller_email='" + txtEmail.Text + "' and seller_password='" + txtPassword.Text + "'and seller_status=1";
            DataTable dtseller = new DataTable();
            SqlDataAdapter adseller = new SqlDataAdapter(selSeller, con);
            adseller.Fill(dtseller);

            //to redirect rejected seller page
            string selrejSeller = "select * from tbl_seller where seller_email='" + txtEmail.Text + "' and seller_password='" + txtPassword.Text + "'and seller_status=2";
            DataTable dtrejseller = new DataTable();
            SqlDataAdapter adrejseller = new SqlDataAdapter(selrejSeller, con);
            adrejseller.Fill(dtrejseller);

            //to redirect seller verification process
            string selverSeller = "select * from tbl_seller where seller_email='" + txtEmail.Text + "' and seller_password='" + txtPassword.Text + "'and seller_status=0";
            DataTable dtverseller = new DataTable();
            SqlDataAdapter adverseller = new SqlDataAdapter(selverSeller, con);
            adverseller.Fill(dtverseller);

            if (dtAdmin.Rows.Count > 0)
            {
                Session["adminname"] = dtAdmin.Rows[0]["admin_name"].ToString();
                Session["adminid"] = dtAdmin.Rows[0]["admin_id"].ToString();

                Response.Redirect("../../Admin/AdminHome.aspx");
            }

            else if (dtuser.Rows.Count > 0)
            {
                Session["username"] = dtuser.Rows[0]["user_name"].ToString();
                Session["userid"] = dtuser.Rows[0]["user_id"].ToString();

                Response.Redirect("../../User/UserHome.aspx");
            }
            else if (dtseller.Rows.Count > 0)
            {
                Session["sellername"] = dtseller.Rows[0]["seller_name"].ToString();
                Session["sellerid"] = dtseller.Rows[0]["seller_id"].ToString();

                Response.Redirect("../../Seller/SellerHome.aspx");
            }
            //to redirect rejected seller page
            else if (dtrejseller.Rows.Count > 0)
            {
                Session["sellerrejname"] = dtrejseller.Rows[0]["seller_name"].ToString();
                Session["sellerrejid"] = dtrejseller.Rows[0]["seller_id"].ToString();

                Response.Redirect("../Rejectedsellerlogin.aspx");
            }
            //to redirect seller verification process
            else if (dtverseller.Rows.Count > 0)
            {
                Session["sellervername"] = dtverseller.Rows[0]["seller_name"].ToString();
                Session["sellerverid"] = dtverseller.Rows[0]["seller_id"].ToString();

                Response.Redirect("../verificationsellers.aspx");
            }
            else
            {
                lblloginmsg.Text = "Invalid login!!!";
            }
        }
    }
}