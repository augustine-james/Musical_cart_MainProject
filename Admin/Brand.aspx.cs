using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Admin
{
    public partial class WebForm8 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        static int editID, flag = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillCategory();
                fillGrid();
            }
        }

        protected void txtbrandsave_Click(object sender, EventArgs e)
        {
            if (flag == 1)
            {
                //edit dulpicate check
                string selAdmin = "select * from tbl_brand where brand_name='" + txtbrand.Text + "' and category_id='" + ddlbrandcategory.SelectedValue + "'";
                DataTable dtAdmin = new DataTable();
                SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
                adpAdmin.Fill(dtAdmin);

                if (dtAdmin.Rows.Count > 0)
                {     
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate Entry!!');", true);
                    ddlbrandcategory.ClearSelection();
                    txtbrand.Text = "";
                }
                else
                {
                    //Edit performs
                    string upQry = "update tbl_brand set brand_name='" + txtbrand.Text + "', category_id='" + ddlbrandcategory.SelectedValue + "' where brand_id='" + editID + "'";
                    SqlCommand cmd = new SqlCommand(upQry, con);
                    cmd.ExecuteNonQuery();
                    flag = 0;
                }
            }
            else
            {
                //check duplicate entry
                string selAdmin = "select * from tbl_brand where brand_name='" + txtbrand.Text + "' and category_id='" + ddlbrandcategory.SelectedValue + "'";
                DataTable dtAdmin = new DataTable();
                SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
                adpAdmin.Fill(dtAdmin);

                if (dtAdmin.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate Entry!!');", true);
                    ddlbrandcategory.ClearSelection();
                    txtbrand.Text = "";
                }


                 else
                {
                    //insertion performs
                    string insQry = "insert into tbl_brand(brand_name,category_id)values('" + txtbrand.Text + "','" + ddlbrandcategory.SelectedValue + "')";
                    SqlCommand cmd = new SqlCommand(insQry, con);
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Inserted Successfully');", true);


                }
            }
            txtbrand.Text = "";
            ddlbrandcategory.ClearSelection();
            fillGrid();
        }

        protected void fillCategory()
        {
            string selQry = "select * from tbl_category";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            ddlbrandcategory.DataSource = dt;
            ddlbrandcategory.DataTextField = "category_name";
            ddlbrandcategory.DataValueField = "category_id";
            ddlbrandcategory.DataBind();
            ddlbrandcategory.Items.Insert(0, "--select--");
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_brand b inner join tbl_category c on b.category_id=c.category_id";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdbrandview.DataSource = dt;
            grdbrandview.DataBind();
        }

        protected void grdbrandview_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_brand where brand_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
            if (e.CommandName == "ed")
            {
                editID = Convert.ToInt32(e.CommandArgument.ToString());
                string selQry = "select * from tbl_brand where brand_id='" + editID + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);
                txtbrand.Text = dt.Rows[0]["brand_name"].ToString();
                ddlbrandcategory.SelectedValue = dt.Rows[0]["category_id"].ToString();
                flag = 1;
            }
        }

        protected void grdbrandview_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdbrandview.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

        protected void txtbrandcancel_Click(object sender, EventArgs e)
        {
            txtbrand.Text = "";
            ddlbrandcategory.ClearSelection();
        }
    }
}