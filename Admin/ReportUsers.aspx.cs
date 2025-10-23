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
    public partial class WebForm23 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillGrid();
            }
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_user u inner join tbl_place p on u.place_id=p.place_id inner join tbl_district d on d.district_id = p.district_id inner join tbl_state t on t.state_id=d.state_id";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grduserview.DataSource = dt;
            grduserview.DataBind();
        }

        protected void grduserview_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grduserview.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

       
        public override void VerifyRenderingInServerForm(Control control)
        {
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=UserReport.xls");
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            using (StringWriter sw = new StringWriter())
            {
                HtmlTextWriter hw = new HtmlTextWriter(sw);
                grduserview.AllowPaging = false;
                this.fillGrid();
                grduserview.HeaderRow.BackColor = Color.White;
                foreach (TableCell cell in grduserview.HeaderRow.Cells)
                {
                    cell.BackColor = grduserview.HeaderStyle.BackColor;
                }
                foreach (GridViewRow row in grduserview.Rows)
                {
                    row.BackColor = Color.White;
                    foreach (TableCell cell in row.Cells)
                    {
                        if (row.RowIndex % 2 == 0)
                        {
                            cell.BackColor = grduserview.AlternatingRowStyle.BackColor;

                        }
                        else
                        {
                            cell.BackColor = grduserview.RowStyle.BackColor;
                        }
                        cell.CssClass = "textmode";
                    }
                }
                grduserview.RenderControl(hw);
                string style = @"<style> .textmode{} </style>";
                Response.Write(style);
                Response.Output.Write(sw.ToString());
                Response.Flush();
                Response.End();
            }
        }
    }
}