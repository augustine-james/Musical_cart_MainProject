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
    public partial class WebForm5 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillFeedback();
            }
        }
        protected void fillFeedback()
        {
            string selQry = "select * from tbl_feedback f inner join tbl_payment p on p.payment_id=f.payment_id inner join tbl_cart c on c.cart_id=p.cart_id inner join tbl_instrument i on i.instrument_id=c.instrument_id inner join tbl_user u on u.user_id=c.user_id inner join tbl_brand b on b.brand_id=i.brand_id inner join tbl_seller s on s.seller_id=i.seller_id where p.feedback_status='1'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            this.fillFeedback();
        }
    }
}