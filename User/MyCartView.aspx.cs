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
    public partial class WebForm10 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillmycart();
            }
        }
        protected void fillmycart()
        {
            string selQry = "select * from tbl_cart c inner join tbl_instrument i on c.instrument_id = i.instrument_id inner join tbl_brand b on b.brand_id = i.brand_id inner join tbl_category t on t.category_id=b.category_id where  cart_paymentstatus='0' and user_id='" + Session["userid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdcartview.DataSource = dt;
            grdcartview.DataBind();
        }

        protected void grdcartview_SelectedIndexChanged(object sender, EventArgs e)
        {
        }

        protected void grdcartview_RowCommand(object sender, GridViewCommandEventArgs e)
        {

            if (e.CommandName == "rem")
            {

                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_cart where cart_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();

                // Re-populate the cart
                fillmycart();
            }
           if (e.CommandName == "ed")
            {
                Session["cartid"] = e.CommandArgument.ToString();
                Response.Redirect("MyCartEdit.aspx");
            }
           
            if(e.CommandName=="pay")
            {
                int carID = Convert.ToInt32(e.CommandArgument.ToString());
                string selQry = "select * from tbl_cart c inner join tbl_instrument i on i.instrument_id=c.instrument_id where cart_id='"+ carID + "'";
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                DataTable dt = new DataTable();
                adp.Fill(dt);

                int currentStock = Convert.ToInt32(dt.Rows[0]["instrument_stock"].ToString());
                int selquandity = Convert.ToInt32(dt.Rows[0]["cart_quantity"].ToString());
                if (selquandity > currentStock)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Out of Stock!!');", true);

                }
                else
                {

                    Session["cartID"] = e.CommandArgument.ToString();
                    Response.Redirect("Payment/first.aspx");
                }
            }
        }

        protected void grdcartview_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdcartview.PageIndex = e.NewPageIndex;
            this.fillmycart();
        }
    }
}