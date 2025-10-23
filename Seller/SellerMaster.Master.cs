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
    public partial class SellerMaster : System.Web.UI.MasterPage
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                Fillsellerprofile();
            }
        }
        protected void Fillsellerprofile()
        {
            string selSeller = "select * from tbl_seller  where seller_id='" + Session["sellerid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selSeller, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            imgLogo.ImageUrl = "../Assests/Music/" + dt.Rows[0]["seller_photo"].ToString();

        }

        protected void Logout_Click(object sender, EventArgs e)
        {
            // Clear session variables
           
            Session["userid"] = null;

            // Redirect to logout page or any other page as needed
            Response.Redirect("Login/Login.aspx");
        }
    }
}