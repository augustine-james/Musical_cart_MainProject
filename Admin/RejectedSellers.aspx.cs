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
    public partial class WebForm11 : System.Web.UI.Page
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
            string selQry = "select * from tbl_seller u inner join tbl_place p on u.place_id=p.place_id inner join tbl_district d on d.district_id = p.district_id inner join tbl_state t on t.state_id=d.state_id where u.seller_status='2'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdseller.DataSource = dt;
            grdseller.DataBind();
        }

        protected void grdseller_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ac")
            {
                int accID = Convert.ToInt32(e.CommandArgument.ToString());
                string upQry = "update tbl_seller set seller_status='1' where seller_id= '" + accID + "'";
                SqlCommand cmd = new SqlCommand(upQry, con);
                cmd.ExecuteNonQuery();
                fillGrid();
            }
        }

        protected void grdseller_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdseller.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }
    }
}