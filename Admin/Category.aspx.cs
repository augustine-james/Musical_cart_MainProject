using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace MusicalInstruments.Admin
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        static int editID, flag = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillGrid();
            }
        }
        protected void btnsave_Click(object sender, EventArgs e)
        {
            string selAdmin = "select * from tbl_category where category_name='" + txtcategory.Text + "'";
            DataTable dtAdmin = new DataTable();
            SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            adpAdmin.Fill(dtAdmin);

            if (dtAdmin.Rows.Count > 0)
            {

                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate Entry!!');", true);

                txtcategory.Text = "";

            }
            else
            {
                if (flag == 1)
                {
                    if (flpcategory.HasFile)
                    {
                        string editedphoto = Path.GetFileName(flpcategory.PostedFile.FileName);
                        flpcategory.SaveAs(Server.MapPath("../Assests/Music/" + editedphoto));

                        string upQry = "update tbl_category set category_name='" + txtcategory.Text + "', category_image='" + editedphoto + "' where category_id='" + editID + "'";
                        SqlCommand cmd = new SqlCommand(upQry, con);
                        cmd.ExecuteNonQuery();
                    }
                    else
                    {
                        string upQry = "update tbl_category set category_name='" + txtcategory.Text + "' where category_id='" + editID + "'";
                        SqlCommand cmd = new SqlCommand(upQry, con);
                        cmd.ExecuteNonQuery();
                    }

                    flag = 0;
                }
                else
                {
                    if (flpcategory.HasFile)
                    {
                        string photoname = Path.GetFileName(flpcategory.PostedFile.FileName);
                        flpcategory.SaveAs(Server.MapPath("../Assests/Music/" + photoname));

                        string insQry = "insert into tbl_category(category_name,category_image) values('" + txtcategory.Text + "','" + photoname + "')";
                        SqlCommand cmd = new SqlCommand(insQry, con);
                        cmd.ExecuteNonQuery();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Inserted Successfully');", true);

                    }
                    else
                    {
                        string insQry = "insert into tbl_category(category_name) values('" + txtcategory.Text + "')";
                        SqlCommand cmd = new SqlCommand(insQry, con);
                        cmd.ExecuteNonQuery();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Inserted Successfully');", true);

                    }
                }

                fillGrid();
                txtcategory.Text = "";
            }
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_category";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdDetails.DataSource = dt;
            grdDetails.DataBind();
        }

        protected void btncancel_Click(object sender, EventArgs e)
        {
            txtcategory.Text = "";
        }

        protected void grdDetails_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdDetails.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

        protected void grdDetails_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_category where category_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
            if (e.CommandName == "ed")
            {
                editID = Convert.ToInt32(e.CommandArgument.ToString());
                string selQry = "select * from tbl_category where category_id='" + editID + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);
               txtcategory.Text = dt.Rows[0]["category_name"].ToString();
                flag = 1;
            }
        }
    }
}