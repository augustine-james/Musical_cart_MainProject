using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace MusicalInstruments.User
{
    public partial class WebForm3 : System.Web.UI.Page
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
            txtconatct.Text = dtuser.Rows[0]["user_contact"].ToString();
            txtname.Text = dtuser.Rows[0]["user_name"].ToString();
            rbtneditgender.SelectedValue = dtuser.Rows[0]["user_gender"].ToString();
        }
        protected void btnupdate_Click(object sender, EventArgs e)
        {
            if (flpedituser.HasFile)
            {
                // Handle the case when file is uploaded
                string edituserphoto = Path.GetFileName(flpedituser.PostedFile.FileName);
                flpedituser.SaveAs(Server.MapPath("../Assests/Music/" + edituserphoto));

                string up = "update tbl_user set user_contact='" + txtconatct.Text + "',user_name='" + txtname.Text + "',user_gender='" + rbtneditgender.SelectedValue + "',user_photo='" + edituserphoto + "' where user_id='" + Session["userid"] + "'";
                SqlCommand cmd = new SqlCommand(up, con);
                cmd.ExecuteNonQuery();
            }
            else
            {
                // Handle the case when no file is uploaded
                string up = "update tbl_user set user_contact='" + txtconatct.Text + "',user_name='" + txtname.Text + "',user_gender='" + rbtneditgender.SelectedValue + "' where user_id='" + Session["userid"] + "'";
                SqlCommand cmd = new SqlCommand(up, con);
                cmd.ExecuteNonQuery();
            }
            Response.Redirect("ViewMyProfile.aspx");
        }
    }
}