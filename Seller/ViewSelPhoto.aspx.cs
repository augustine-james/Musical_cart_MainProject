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
    public partial class WebForm9 : System.Web.UI.Page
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
            string selSeller = "select * from tbl_seller u inner join tbl_place p on p.place_id=u.place_id inner join tbl_district d on d.district_id=p.district_id inner join tbl_state t on t.state_id=d.state_id where u.seller_id='" + Session["sellerid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selSeller, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            Image1.ImageUrl = "../Assests/Music/" + dt.Rows[0]["seller_photo"].ToString();
           
        }
    }
}