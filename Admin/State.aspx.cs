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
    public partial class WebForm19 : System.Web.UI.Page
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
        protected void fillGrid()
        {
            string selQry = "select * from tbl_state";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdstate.DataSource = dt;
            grdstate.DataBind();
        }
        protected void btnstatesave_Click(object sender, EventArgs e)
        {
            string selAdmin = "select * from tbl_state where state_name='" + txtstate.Text + "'";
            DataTable dtAdmin = new DataTable();
            SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            adpAdmin.Fill(dtAdmin);

            if (dtAdmin.Rows.Count > 0)
            {

                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate Entry!!');", true);

                txtstate.Text = "";

            }
            else
            {
                if (flag == 1)
                {
                    string upQry = "update tbl_state set state_name='" + txtstate.Text + "'where state_id='" + editID + "'";
                    SqlCommand cmd = new SqlCommand(upQry, con);
                    cmd.ExecuteNonQuery();
                    flag = 0;
                }
                else
                {
                    string insQry = "insert into tbl_state(state_name)values('" + txtstate.Text + "')";
                    SqlCommand cmd = new SqlCommand(insQry, con);
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('State Inserted Successfully');", true);

                }
                fillGrid();
                txtstate.Text = "";
            }
        }

        protected void btnstatecancel_Click(object sender, EventArgs e)
        {
            txtstate.Text = "";
        }

       
        protected void grdstate_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdstate.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

        protected void grdstate_PageIndexChanging1(object sender, GridViewPageEventArgs e)
        {
            grdstate.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_state where state_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
            if (e.CommandName == "ed")
            {
                editID = Convert.ToInt32(e.CommandArgument.ToString());
                string selQry = "select * from tbl_state where state_id='" + editID + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);
                txtstate.Text = dt.Rows[0]["state_name"].ToString();
                flag = 1;
            }
        }
    }
}