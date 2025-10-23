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

    public partial class WebForm5 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillCategory();
                fillGrid();
                valsellerbrand.InitialValue = "0";
                valsellercategory.InitialValue = "0";

            }
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id=p.brand_id inner join tbl_category d on d.category_id = p.category_id where seller_id='"+Session["sellerid"]+"'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdinstrumentsview.DataSource = dt;
            grdinstrumentsview.DataBind();
        }

        //protected void btneditinstrument_Click(object sender, EventArgs e)
        //{
        //    Response.Redirect("InstrumentsEdit.aspx");
        //}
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

            ddl_sellercategory.DataSource = dt;
            ddl_sellercategory.DataTextField = "category_name";
            ddl_sellercategory.DataValueField = "category_id";
            ddl_sellercategory.DataBind();
            
        }
        protected void fillBrand()
        {
            string selQry = "select * from tbl_brand where category_id='" + ddl_sellercategory.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            DataRow selectRow = dt.NewRow();
            selectRow["brand_id"] = "0"; // Assuming district_id is of type string
            selectRow["brand_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddl_sellerbrand.DataSource = dt;
            ddl_sellerbrand.DataTextField = "brand_name";
            ddl_sellerbrand.DataValueField = "brand_id";
            ddl_sellerbrand.DataBind();

        }
        protected void grdinstrumentsview_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_instrument where instrument_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
            if (e.CommandName == "ed")
            {
                Session["instrumentid"] = e.CommandArgument.ToString();
                Response.Redirect("InstrumentsEdit.aspx");
            }
            
        }

        protected void ddl_sellercategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillBrand();
        }

        protected void ddl_sellerbrand_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillGrid();
        }

        protected void btn_filter_Click(object sender, EventArgs e)
        {
            string seler = ddl_sellerbrand.SelectedValue;
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id = p.category_id  where p.brand_id='" + ddl_sellerbrand.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdinstrumentsview.DataSource = dt;
            grdinstrumentsview.DataBind();
        }

        protected void btncancel_Click(object sender, EventArgs e)
        {
            ddl_sellerbrand.ClearSelection();
            ddl_sellercategory.ClearSelection();
            fillGrid();
        }

        protected void grdinstrumentsview_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdinstrumentsview.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }
    }
}