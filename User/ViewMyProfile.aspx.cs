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
            string selUser = "select * from tbl_user u inner join tbl_place p on p.place_id=u.place_id inner join tbl_district d on d.district_id=p.district_id inner join tbl_state t on t.state_id=d.state_id where u.user_id='" + Session["userid"] + "'";
            DataTable dtuser = new DataTable();
            SqlDataAdapter adpuser = new SqlDataAdapter(selUser, con);
            adpuser.Fill(dtuser);
            dtlsuserview.DataSource = dtuser;
            dtlsuserview.DataBind();
            Image1.ImageUrl = "../Assests/Music/" + dtuser.Rows[0]["user_photo"].ToString();
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewUserPhoto.aspx");
        }
    }
}