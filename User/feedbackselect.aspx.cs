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
    public partial class WebForm17 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {

                fillOrders();

            }
        }
        protected void fillOrders()
        {
            string selQry = "select * from tbl_payment p inner join tbl_cart c on p.cart_id=c.cart_id inner join tbl_user u on u.user_id=c.user_id inner join tbl_instrument i on i.instrument_id=c.instrument_id inner join tbl_seller s on s.seller_id=i.seller_id inner join tbl_brand b on b.brand_id=i.brand_id inner join tbl_category r on r.category_id=b.category_id where delivery_status='Deliverd' and c.user_id = '" + Session["userid"] + "' and feedback_status='0'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdorders.DataSource = dt;
            grdorders.DataBind();

        }

        protected void grdorders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "feed")
            {
                Session["feedid"] = e.CommandArgument.ToString();
                Response.Redirect("PostFeedback.aspx");
            }
        }

        protected void grdorders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdorders.PageIndex = e.NewPageIndex;
            this.fillOrders();
        }
    }
}