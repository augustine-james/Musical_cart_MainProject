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
    public partial class WebForm11 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {

                fillOut();

            }
        }
        protected void fillOut()
        {
            string selQry = "select * from tbl_payment p inner join tbl_cart c on p.cart_id=c.cart_id inner join tbl_user u on u.user_id=c.user_id inner join tbl_instrument i on i.instrument_id=c.instrument_id inner join tbl_seller s on s.seller_id=i.seller_id inner join tbl_brand b on b.brand_id=i.brand_id inner join tbl_category r on r.category_id=b.category_id where delivery_status = 'Shipped' and i.seller_id = '" + Session["sellerid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdoutnow.DataSource = dt;
            grdoutnow.DataBind();
        }
        protected void grdoutnow_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "on")
            {
                int payID = Convert.ToInt32(e.CommandArgument.ToString());
                string up2Qry = "update tbl_payment set delivery_status='Out for Delivery',delivery_statusdate=GETDATE() where payment_id='" + payID + "'";
                SqlCommand cmd2 = new SqlCommand(up2Qry, con);
                cmd2.ExecuteNonQuery();
                Response.Redirect("OrdersShipped.aspx");
            }
        }

        protected void grdoutnow_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdoutnow.PageIndex = e.NewPageIndex;
            this.fillOut();
        }
    }
}