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
    public partial class WebForm4 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillProfile();
            }
        }
        protected void fillProfile()
        {
            string selUser = "select * from tbl_user where user_id='" + Session["userid"] + "'";
            DataTable dtuser = new DataTable();
            SqlDataAdapter adpuser = new SqlDataAdapter(selUser, con);
            adpuser.Fill(dtuser);
            txtcontact.Text = dtuser.Rows[0]["user_conatct"].ToString();
            txtname.Text = dtuser.Rows[0]["user_name"].ToString();

        }
    }
}