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
    public partial class WebForm8 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillCategory();
                fillGrid();
                RequiredFieldValidator2.InitialValue = "0";
                RequiredFieldValidator1.InitialValue = "0";
                RequiredFieldValidator3.InitialValue = "0";
                
            }
        }
        protected void fillCategory()
        {
            string selQry = "select * from tbl_category ";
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
        protected void fillInstrument()
        {
            string selQry = "select * from tbl_instrument i inner join  tbl_seller s on i.seller_id=s.seller_id where brand_id='" + ddlbrand.SelectedValue + "' and i.seller_id='" + Session["sellerid"] + "' ";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            DataRow selectRow = dt.NewRow();
            selectRow["instrument_id"] = "0"; // Assuming district_id is of type string
            selectRow["instrument_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddlinstrument.DataSource = dt;
            ddlinstrument.DataTextField = "instrument_name";
            ddlinstrument.DataValueField = "instrument_id";
            ddlinstrument.DataBind();
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_stock s inner join tbl_instrument i on s.instrument_id=i.instrument_id inner join tbl_seller l on l.seller_id=i.seller_id inner join tbl_brand b on b.brand_id=i.brand_id inner join tbl_category c on c.category_id=b.category_id where i.seller_id='"+Session["sellerid"]+"'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdaddstock.DataSource = dt;
            grdaddstock.DataBind();
        }

        protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillBrand();
        }

        protected void ddlbrand_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillInstrument();
        }

        protected void btnadd_Click(object sender, EventArgs e)
        {
            string insQry = "insert into tbl_stock(instrument_id,stock_quandity,stock_date)values('" + ddlinstrument.SelectedValue + "','" + txtaddstock.Text + "',GETDATE())";
            SqlCommand cmd1 = new SqlCommand(insQry, con);
            cmd1.ExecuteNonQuery();
           
                string selQry = "select * from tbl_instrument where instrument_id='" + ddlinstrument.SelectedValue + "'";
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                DataTable dt = new DataTable();
                adp.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    int currentquandity = Convert.ToInt32(dt.Rows[0]["instrument_stock"].ToString());
                int totalStock = currentquandity + Convert.ToInt32(txtaddstock.Text);

                string upQry = "update tbl_instrument set instrument_stock='" + totalStock + "' where instrument_id='" + ddlinstrument.SelectedValue + "'";
                SqlCommand cmd = new SqlCommand(upQry, con);
                cmd.ExecuteNonQuery();
            }
            ddlcategory.ClearSelection();
            ddlbrand.ClearSelection();
            ddlbrand.ClearSelection();
            ddlinstrument.ClearSelection();
            txtaddstock.Text = "";
           
            fillGrid();

        }

        protected void btncancel_Click(object sender, EventArgs e)
        {
            ddlcategory.ClearSelection();
            ddlbrand.ClearSelection();
            ddlbrand.ClearSelection();
            ddlinstrument.ClearSelection();
            txtaddstock.Text = "";
          
        }

        protected void grdaddstock_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                string selQry = "SELECT * FROM tbl_stock WHERE stock_id = @stock_id";
                using (SqlCommand cmd = new SqlCommand(selQry, con))
                {
                    cmd.Parameters.AddWithValue("@stock_id", e.CommandArgument);
                    using (SqlDataAdapter adp = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adp.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            int addedQuantity;
                            if (int.TryParse(dt.Rows[0]["stock_quandity"].ToString(), out addedQuantity))
                            {
                                string instrumentId = dt.Rows[0]["instrument_id"].ToString();

                                // Delete the record from tbl_stock
                                string delQry = "DELETE FROM tbl_stock WHERE stock_id = @stock_id";
                                using (SqlCommand deleteCmd = new SqlCommand(delQry, con))
                                {
                                    deleteCmd.Parameters.AddWithValue("@stock_id", e.CommandArgument);
                                    deleteCmd.ExecuteNonQuery();
                                }

                                // Update tbl_instrument to subtract the stock
                                string upQry = "UPDATE tbl_instrument SET instrument_stock = instrument_stock - @addedQuantity WHERE instrument_id = @instrument_id";
                                using (SqlCommand updateCmd = new SqlCommand(upQry, con))
                                {
                                    updateCmd.Parameters.AddWithValue("@addedQuantity", addedQuantity);
                                    updateCmd.Parameters.AddWithValue("@instrument_id", instrumentId);
                                    updateCmd.ExecuteNonQuery();
                                }
                            }
                            else
                            {
                                // Handle conversion errors
                            }
                        }
                    }
                }
            }

            fillGrid();
            }
        }
    }
