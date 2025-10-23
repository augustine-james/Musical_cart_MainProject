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
    public partial class WebForm5 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
        }

        protected void btncomplaint_Click(object sender, EventArgs e)
        {
            string insQry = "insert into tbl_complaint(complaint_title,complaint_description,complaint_date,complaint_status,user_id)values('" + txtcomplainttitle.Text + "','" + txtcomplaintcont.Text + "',GETDATE(),'0','"+Session["userid"]+"')";
            SqlCommand cmd = new SqlCommand(insQry, con);
            cmd.ExecuteNonQuery();
            lblcomplaint.Text = "complaint posted";
            txtcomplaintcont.Text = "";
            txtcomplainttitle.Text = "";
        }

        protected void btncomplaintcancel_Click(object sender, EventArgs e)
        {
            txtcomplaintcont.Text = "";
            txtcomplainttitle.Text = "";
        }
    }
}