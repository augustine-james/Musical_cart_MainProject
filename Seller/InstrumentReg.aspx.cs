using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace MusicalInstruments.Seller
{
    public partial class WebForm4 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillCategory();
                valbrand.InitialValue = "0";
                valcategory.InitialValue = "0";
            }
        }

        protected void btninstrumentsave_Click(object sender, EventArgs e)
        {
            string instrumentimage = Path.GetFileName(flpinstrumentimg1.PostedFile.FileName.ToString());
            flpinstrumentimg1.SaveAs(Server.MapPath("../Assests/Music/" + instrumentimage));

            string insQry = "insert into tbl_instrument(instrument_name,brand_id,instrument_price,instrument_image1,instrument_description,delivery_charge,instrument_stock,instrument_date,seller_id)values('" + txtinstrumentname.Text + "','" + ddlbrand.SelectedValue + "','" + txtinstrumentprice.Text + "','" + instrumentimage + "','" + txtinstrumentdes.Text + "','" + txt_deliverycharge.Text + "','" + txtcurrentstock.Text + "',GETDATE(),'" + Session["sellerid"] + "')";
            SqlCommand cmd = new SqlCommand(insQry, con);
            cmd.ExecuteNonQuery();
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Instrument Registered successfully');", true);

            //fillGrid();
            txtinstrumentname.Text = "";
            txtinstrumentprice.Text = "";
            txtinstrumentdes.Text = "";
            txt_deliverycharge.Text = "";
            txtcurrentstock.Text = "";
            ddlbrand.ClearSelection();
            ddlcategory.ClearSelection();

        }
        protected void fillCategory()
        {

            string selQry = "select * from tbl_category";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            DataRow selectRow = dt.NewRow();
            selectRow["category_id"] = "0"; // Assuming district_id is of type string
            selectRow["category_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddlcategory.DataSource = dt;
            ddlcategory.DataTextField = "category_name";
            ddlcategory.DataValueField = "category_id";
            ddlcategory.DataBind();
        }
        protected void fillBrand()
        {
            string selQry = "select * from tbl_brand where category_id='" + ddlcategory.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            DataRow selectRow = dt.NewRow();
            selectRow["brand_id"] = "0"; // Assuming district_id is of type string
            selectRow["brand_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddlbrand.DataSource = dt;
            ddlbrand.DataTextField = "brand_name";
            ddlbrand.DataValueField = "brand_id";
            ddlbrand.DataBind();
          
        }
        protected void btninstrumentcancel_Click(object sender, EventArgs e)
        {
            txtinstrumentname.Text = "";
            txtinstrumentprice.Text = "";
            txtinstrumentdes.Text = "";
            txtcurrentstock.Text = "";
            ddlbrand.ClearSelection();
            ddlcategory.ClearSelection();
        }

        protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillBrand();
        }
    }
}