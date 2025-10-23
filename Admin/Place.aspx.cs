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
    public partial class WebForm4 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        static int editID, flag = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillState();
                valdistrict.InitialValue = "0";
                valstate.InitialValue = "0";
                
                fillGrid();
            }
            ddlstate.SelectedIndexChanged += new EventHandler(ddlstate_SelectedIndexChanged);
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            string checkQuery = "SELECT COUNT(*) FROM tbl_place WHERE place_name = @place_name AND district_id = @district_id";
            SqlCommand checkCmd = new SqlCommand(checkQuery, con);
            checkCmd.Parameters.AddWithValue("@place_name", txtplacename.Text);
            checkCmd.Parameters.AddWithValue("@district_id", ddldistrict.SelectedValue);
            int existingCount = (int)checkCmd.ExecuteScalar();

            // If the count is greater than 0, it means the entry already exists
            if (existingCount > 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate entry exists for the selected state and district.');", true);
            }
            else
            {
                if (flag == 1)
                {
                    //edit in duplicate valuess
                    string checkQuery1 = "SELECT COUNT(*) FROM tbl_place WHERE place_name = @place_name AND district_id = @district_id";
                    SqlCommand checkCmd1 = new SqlCommand(checkQuery1, con);
                    checkCmd1.Parameters.AddWithValue("@place_name", txtplacename.Text);
                    checkCmd1.Parameters.AddWithValue("@district_id", ddldistrict.SelectedValue);
                    int existingCount1 = (int)checkCmd1.ExecuteScalar();

                    // If the count is greater than 0, it means the entry already exists
                    if (existingCount > 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Duplicate entry exists for the selected state and district.');", true);
                    }
                    else
                    {
                        //edit performs
                        string upQry = "update tbl_place set place_name='" + txtplacename.Text + "', district_id='" + ddldistrict.SelectedValue + "' where place_id='" + editID + "'";
                        SqlCommand cmd = new SqlCommand(upQry, con);
                        cmd.ExecuteNonQuery();
                        flag = 0;
                    }
                }
                else
                {

                    string insQry = "insert into tbl_place(place_name,district_id)values('" + txtplacename.Text + "','" + ddldistrict.SelectedValue + "')";
                    SqlCommand cmd = new SqlCommand(insQry, con);
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Inserted Successfully');", true);
                }
            }
            txtplacename.Text = "";
            ddldistrict.ClearSelection();
            fillGrid();
        }
       
        protected void fillState()
        {
            string selQry = "select * from tbl_state";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "state_name ASC";
            dt = dt.DefaultView.ToTable();

            DataRow selectRow = dt.NewRow();
            selectRow["state_id"] = "0"; // Assuming district_id is of type string
            selectRow["state_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);
            

            ddlstate.DataSource = dt;
            ddlstate.DataTextField = "state_name";
            ddlstate.DataValueField = "state_id";
            ddlstate.DataBind();

        }
        protected void fillDistrict()
        {
            string selQry = "select * from tbl_district where state_id='" + ddlstate.SelectedValue + "' ";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "district_name ASC";
            dt = dt.DefaultView.ToTable();

            DataRow selectRow = dt.NewRow();
            selectRow["district_id"] = "0"; // Assuming district_id is of type string
            selectRow["district_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

          

            ddldistrict.DataSource = dt;
            ddldistrict.DataTextField = "district_name";
            ddldistrict.DataValueField = "district_id";
            ddldistrict.DataBind();
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_place p inner join tbl_district d on p.district_id=d.district_id inner join tbl_state s on s.state_id=d.state_id";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdDetails.DataSource = dt;
            grdDetails.DataBind();
        }

        protected void grdDetails_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                int delID = Convert.ToInt32(e.CommandArgument.ToString());
                string delQry = "delete from tbl_place where place_id='" + delID + "'";
                SqlCommand cmd = new SqlCommand(delQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
            if (e.CommandName == "ed")
            {
                editID = Convert.ToInt32(e.CommandArgument.ToString());
                string selQry = "select * from tbl_place p inner join tbl_district d on d.district_id=p.district_id inner join tbl_state s on s.state_id=d.state_id where place_id='" + editID + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);

                txtplacename.Text = dt.Rows[0]["place_name"].ToString();

                // Set the selected state
                ddlstate.SelectedValue = dt.Rows[0]["state_id"].ToString();

                // Populate districts based on the selected state
                fillDistrict();

                // Set the selected district
                ddldistrict.SelectedValue = dt.Rows[0]["district_id"].ToString();

                flag = 1;
            }
        }

        protected void grdDetails_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void grdDetails_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdDetails.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }

        protected void btncancel_Click(object sender, EventArgs e)
        {
            txtplacename.Text = "";
            ddldistrict.ClearSelection();
            ddlstate.ClearSelection();
        }

        protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillDistrict(); // Populate district dropdown list based on selected state
        }
    }
}