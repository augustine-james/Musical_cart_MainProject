using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;
using System.Drawing;
using System.Data.SqlClient;
using System.Configuration;

namespace MusicalInstruments.Admin
{
    public partial class WebForm16 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillSeller();
                fillGrid();
            }
        }
        protected void fillSeller()
        {
            string selQry = "select * from tbl_seller where seller_status=1";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            ddlsellerselect.DataSource = dt;
            ddlsellerselect.DataTextField = "seller_name";
            ddlsellerselect.DataValueField = "seller_id";
            ddlsellerselect.DataBind();
            ddlsellerselect.Items.Insert(0, "--select--");
        }
        

        protected void fillGrid()
        {
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id = p.category_id inner join tbl_seller s on s.seller_id=u.seller_id and seller_status=1";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdDetails.DataSource = dt;
            grdDetails.DataBind();
        }

        //accepted seller starts

        protected void ddlsellerselect_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillGrid();
        }

        protected void btnsellerview_Click(object sender, EventArgs e)
        {
            string seler = ddlsellerselect.SelectedValue;
            string selQry = "select * from tbl_instrument u inner join tbl_brand p on u.brand_id = p.brand_id inner join tbl_category d on d.category_id = p.category_id inner join tbl_seller s on s.seller_id=u.seller_id where s.seller_id='" + ddlsellerselect.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdDetails.DataSource = dt;
            grdDetails.DataBind();
          
        }

        protected void btncancel_Click(object sender, EventArgs e)
        {
            ddlsellerselect.ClearSelection();
            fillGrid();
        }
        //Accepted seller ends
        

        protected void grdDetails_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdDetails.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }
        public override void VerifyRenderingInServerForm(Control control)
        {
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=Sellers_Report.xls");
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            using (StringWriter sw = new StringWriter())
            {
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                grdDetails.AllowPaging = false;
                this.fillGrid();
                grdDetails.HeaderRow.BackColor = Color.White;
                foreach (TableCell cell in grdDetails.HeaderRow.Cells)
                {
                    cell.BackColor = grdDetails.HeaderStyle.BackColor;
                }
                foreach (GridViewRow row in grdDetails.Rows)
                {
                    row.BackColor = Color.White;
                    foreach (TableCell cell in row.Cells)
                    {
                        if (row.RowIndex % 2 == 0)
                        {
                            cell.BackColor = grdDetails.AlternatingRowStyle.BackColor;

                        }
                        else
                        {
                            cell.BackColor = grdDetails.RowStyle.BackColor;
                        }
                        cell.CssClass = "textmode";
                    }
                }
                grdDetails.RenderControl(hw);
                string style = @"<style> .textmode{} </style>";
                Response.Write(style);
                Response.Output.Write(sw.ToString());
                Response.Flush();
                Response.End();
            }
        }
    }
    
}