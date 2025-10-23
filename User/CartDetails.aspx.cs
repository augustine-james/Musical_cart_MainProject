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
    public partial class WebForm9 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                
                fillcart();
                txtquandity.Text = "1";
            }
           
        }
        protected void fillcart()
        {
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id=p.category_id where instrument_id='" + Session["insID"] + "'";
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
        }

        protected void btncartsave_Click(object sender, EventArgs e)
        {

            string selQry = "select * from tbl_instrument where instrument_id='" + Session["insID"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            
            //checking for out of stock
            int currentStock = Convert.ToInt32(dt.Rows[0]["instrument_stock"].ToString());
            int requestedQuantity = Convert.ToInt32(txtquandity.Text);

            if (requestedQuantity > currentStock)
            {
                lblstockmsg.Text = "Out of stock";
                
            }

            else
            {
                //store the balance qty
                //int balancequty = (currentStock - requestedQuantity);
                //string upQry = "update tbl_instrument set instrument_stock='" + balancequty + "' where instrument_id='" + Session["insID"] + "'";
                //SqlCommand cmd = new SqlCommand(upQry, con);
                //cmd.ExecuteNonQuery();

                //finding total amount
                int Price = Convert.ToInt32(dt.Rows[0]["instrument_price"].ToString());
                int deliverycharge = Convert.ToInt32(dt.Rows[0]["delivery_charge"].ToString());
                int total = (Price * requestedQuantity) + deliverycharge;
                //insertion performs
                string insQry = "insert into tbl_cart(cart_quantity,cart_deliveryaddress,cart_date,instrument_id,user_id,cart_totalamount,cart_pincode,cart_paymentstatus)values('" + txtquandity.Text + "','" + txtdelivertaddress.Text + "',GETDATE(),'" + Session["insID"] + "','" + Session["userid"] + "','" + total + "','" + txtpincode.Text + "','0')";
                SqlCommand cmd1 = new SqlCommand(insQry, con);
                cmd1.ExecuteNonQuery();
                txtquandity.Text = "";
                txtdelivertaddress.Text = "";
                txtpincode.Text = "";

                lblcartmsg.Text = "Successfully added to cart";
            }

        }
        protected void btncartcancel_Click(object sender, EventArgs e)
        {
            txtquandity.Text = "";
            txtdelivertaddress.Text = "";
            txtpincode.Text = "";
        }

        protected void btnquantityadd_Click(object sender, EventArgs e)
        {
            int currentValue = int.Parse(txtquandity.Text);
            currentValue++;

            // Set the updated value back to the textbox
            txtquandity.Text = currentValue.ToString();
        }

        protected void btnquantityminus_Click(object sender, EventArgs e)
        {
            int currentValue = int.Parse(txtquandity.Text);
            if (currentValue > 1)
            {
                currentValue--;
            }

            // Set the updated value back to the textbox
            txtquandity.Text = currentValue.ToString();
        }
    }
}