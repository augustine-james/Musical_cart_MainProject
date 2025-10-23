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
    public partial class WebForm11 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                txteditquandity.Text = "0";

                fillcart();

                string selQry = "select * from tbl_cart where cart_id='" + Session["cartid"] + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);
               
                txteditdelivertaddress.Text = dt.Rows[0]["cart_deliveryaddress"].ToString();
                txteditpincode.Text = dt.Rows[0]["cart_pincode"].ToString();
               
            }
        }
        protected void fillcart()
        {
            string selQry = "select * from tbl_cart r inner join tbl_instrument i on r.instrument_id = i.instrument_id inner join tbl_brand b on b.brand_id=i.brand_id inner join tbl_category c on c.category_id=b.category_id where cart_id='" + Session["cartid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            lblname.Text = dt.Rows[0]["instrument_name"].ToString();
            lblcategory.Text = dt.Rows[0]["category_name"].ToString();
            lblbrand.Text = dt.Rows[0]["brand_name"].ToString();
            lblprice.Text = dt.Rows[0]["instrument_price"].ToString();
            lbl_deliverycharge.Text = dt.Rows[0]["delivery_charge"].ToString();
            imginstrument1.ImageUrl = "../Assests/Music/" + dt.Rows[0]["instrument_image1"].ToString();
            lbldes.Text = dt.Rows[0]["instrument_description"].ToString();
            lblcurrntstock.Text = dt.Rows[0]["instrument_stock"].ToString();
            lblselqty.Text = dt.Rows[0]["cart_quantity"].ToString();

        }

        protected void btncartsave_Click(object sender, EventArgs e)
        {
            string selQry = "select * from tbl_cart r inner join tbl_instrument i on r.instrument_id = i.instrument_id where cart_id='" + Session["cartid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            //checking for out of stock
            int currentStock = Convert.ToInt32(dt.Rows[0]["instrument_stock"].ToString());
            int additionalQuantity = Convert.ToInt32(txteditquandity.Text);
            int selquandity = Convert.ToInt32(dt.Rows[0]["cart_quantity"].ToString());
            int currentqty = (additionalQuantity + selquandity);

        if(additionalQuantity==0)
            {
                int Price = Convert.ToInt32(dt.Rows[0]["instrument_price"].ToString());
                int deliverycharge = Convert.ToInt32(dt.Rows[0]["delivery_charge"].ToString());
                int total = (Price * currentqty) + deliverycharge;
                //updating cart details
                string up1Qry = "update tbl_cart set cart_totalamount='" + total + "',cart_quantity='" + currentqty + "',cart_deliveryaddress='" + txteditdelivertaddress.Text + "',cart_pincode='" + txteditpincode.Text + "' where  cart_id='" + Session["cartid"] + "'";
                SqlCommand cmd1 = new SqlCommand(up1Qry, con);
                cmd1.ExecuteNonQuery();
                txteditquandity.Text = "";
                txteditdelivertaddress.Text = "";
                txteditpincode.Text = "";

                Response.Redirect("MyCartView.aspx");
            }

            else if (currentqty > currentStock)
            {
                lblstockmsg.Text = "Out of stock";

            }
          
            else
            {
                int Price = Convert.ToInt32(dt.Rows[0]["instrument_price"].ToString());
                int deliverycharge = Convert.ToInt32(dt.Rows[0]["delivery_charge"].ToString());
                int total = (Price * currentqty) + deliverycharge;
                //updating cart details
                string up1Qry = "update tbl_cart set cart_totalamount='" + total + "',cart_quantity='" + currentqty + "',cart_deliveryaddress='" + txteditdelivertaddress.Text + "',cart_pincode='" + txteditpincode.Text + "' where  cart_id='" + Session["cartid"] + "'";
                SqlCommand cmd1 = new SqlCommand(up1Qry, con);
                cmd1.ExecuteNonQuery();
                txteditquandity.Text = "";
                txteditdelivertaddress.Text = "";
                txteditpincode.Text = "";

                Response.Redirect("MyCartView.aspx");
            }


        }

        protected void btncartcancel_Click(object sender, EventArgs e)
        {
            txteditquandity.Text = "";
            txteditdelivertaddress.Text = "";
            txteditpincode.Text = "";
        }

        protected void btneditaddquantity_Click(object sender, EventArgs e)
        {
            int currentValue = int.Parse(txteditquandity.Text);
            currentValue++;

            // Set the updated value back to the textbox
            txteditquandity.Text = currentValue.ToString();
        }
            protected void btneditminusquantity_Click(object sender, EventArgs e)
        {
            int currentValue = int.Parse(txteditquandity.Text);
            if (currentValue > 0)
            {
                currentValue--;
            }

            // Set the updated value back to the textbox
            txteditquandity.Text = currentValue.ToString();
        }
    }
}