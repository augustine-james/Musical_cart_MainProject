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
    public partial class WebForm20 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            string selQry = "select * from tbl_seller where seller_id='" + Session["sid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            
            imgsellerproof1.ImageUrl = "../Assests/Music/" + dt.Rows[0]["seller_proof1"].ToString();
           
        }
    }
}