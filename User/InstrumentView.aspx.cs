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
    public partial class WebForm13 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillCategory();
                fillDatalist();
               
            }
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

            ddlusercategory.DataSource = dt;
            ddlusercategory.DataTextField = "category_name";
            ddlusercategory.DataValueField = "category_id";
            ddlusercategory.DataBind();

        }
        protected void fillBrand()
        {
            string selQry = "select * from tbl_brand where category_id='" + ddlusercategory.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            DataRow selectRow = dt.NewRow();
            selectRow["brand_id"] = "0"; // Assuming district_id is of type string
            selectRow["brand_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddluserbrand.DataSource = dt;
            ddluserbrand.DataTextField = "brand_name";
            ddluserbrand.DataValueField = "brand_id";
            ddluserbrand.DataBind();

        }
        protected void fillDatalist()
        {
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id = p.category_id ";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dtlinstrument.DataSource = dt;
            dtlinstrument.DataBind();
        }
        protected void ddlusercategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillBrand();
        }

        protected void ddluserbrand_SelectedIndexChanged(object sender, EventArgs e)
        {
            string seler = ddluserbrand.SelectedValue;
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id = p.category_id  where p.brand_id='" + ddluserbrand.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dtlinstrument.DataSource = dt;
            dtlinstrument.DataBind();

        }

        protected void dtlinstrument_ItemCommand(object source, DataListCommandEventArgs e)
        {

            if (e.CommandName == "see")
            {
                Session["insID"] = e.CommandArgument.ToString();
                Response.Redirect("CartDetails.aspx");
            }
        }

        protected void imgbutton_Click(object sender, ImageClickEventArgs e)
        {
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id = p.category_id  where instrument_name='" + txtinssearch.Text + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dtlinstrument.DataSource = dt;
            dtlinstrument.DataBind();
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            txtinssearch.Text = "";
            ddluserbrand.ClearSelection();
            ddlusercategory.ClearSelection();
            fillDatalist();
        }
    }
}