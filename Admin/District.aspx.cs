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
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        static int editID, flag = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillGrid();
                fillState();
            }

        }


        protected void fillGrid()
        {
            string selQry = "select * from tbl_district p inner join tbl_state d on p.state_id=d.state_id";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdDetails.DataSource = dt;
            grdDetails.DataBind();
        }
        protected void fillState()
        {
            string selQry = "select * from tbl_state";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "state_name ASC";
            dt = dt.DefaultView.ToTable();
            ddlstate.DataSource = dt;
            ddlstate.DataTextField = "state_name";
            ddlstate.DataValueField = "state_id";
            ddlstate.DataBind();
            ddlstate.Items.Insert(0, "--select--");

        }
        protected void btncancel_Click(object sender, EventArgs e)
        {
            txtdistrict.Text = "";
            ddlstate.ClearSelection();
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            if (flag == 1)
            {
                //edit dulpicate check
                string selAdmin = "select * from tbl_district where district_name='" + txtdistrict.Text + "' and state_id='" + ddlstate.SelectedValue + "'";
                DataTable dtAdmin = new DataTable();
                SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
                adpAdmin.Fill(dtAdmin);

                if (dtAdmin.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate Entry!!');", true);
                    ddlstate.ClearSelection();
                    txtdistrict.Text = "";
                }
                else
                {
                    //Edit performs
                    string upQry = "update tbl_district set district_name='" + txtdistrict.Text + "', state_id='" + ddlstate.SelectedValue + "' where district_id='" + editID + "'";
                    SqlCommand cmd = new SqlCommand(upQry, con);
                    cmd.ExecuteNonQuery();
                    flag = 0;
                }
            }
            else
            {
                //check duplicate entry
                string selAdmin = "select * from tbl_district where district_name='" + txtdistrict.Text + "' and state_id='" + ddlstate.SelectedValue + "'";
                DataTable dtAdmin = new DataTable();
                SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
                adpAdmin.Fill(dtAdmin);

                if (dtAdmin.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate Entry!!');", true);
                    ddlstate.ClearSelection();
                    txtdistrict.Text = "";
                }


                else
                {
                    //insertion performs
                    string insQry = "insert into tbl_district(district_name,state_id)values('" + txtdistrict.Text + "','" + ddlstate.SelectedValue + "')";
                    SqlCommand cmd = new SqlCommand(insQry, con);
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('District Inserted Successfully');", true);


                }
            }
            fillGrid();
            txtdistrict.Text = "";
            ddlstate.ClearSelection();
        }

        protected void grdDetails_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdDetails.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

        protected void grdDetails_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if(e.CommandName=="del")
            {
                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_district where district_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
            if (e.CommandName == "ed")
            {
                editID = Convert.ToInt32(e.CommandArgument.ToString());
                string selQry = "select * from tbl_district where district_id='" + editID + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);
                txtdistrict.Text = dt.Rows[0]["district_name"].ToString();
                ddlstate.SelectedValue = dt.Rows[0]["state_id"].ToString();
                flag = 1;
            }

        }

       
    }
}