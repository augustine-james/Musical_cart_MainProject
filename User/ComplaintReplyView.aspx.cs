using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.User
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
            {
                con.Open();
                if (!IsPostBack)
                {
                fillComplaint();
                }
            }
        protected void fillComplaint()
        {
            string selQry = "select * from tbl_complaint  where user_id='" + Session["userid"] + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdcomplaints.DataSource = dt;
            grdcomplaints.DataBind();
        }

        protected void grdcomplaints_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdcomplaints.PageIndex = e.NewPageIndex;
            this.fillComplaint();
        }
    }
}