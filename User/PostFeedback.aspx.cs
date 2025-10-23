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
    public partial class WebForm14 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                
            }
        }

        protected void btnfeedbackpost_Click(object sender, EventArgs e)
        {
            string insQry = "insert into tbl_feedback(feedback_content,feedback_date,payment_id)values('" + txtfeedback.Text + "',GETDATE(),'" + Session["feedid"] + "')";
            SqlCommand cmd = new SqlCommand(insQry, con);
            cmd.ExecuteNonQuery();

            string up2Qry = "update tbl_payment set feedback_status='1' where payment_id='" + Session["feedid"] + "'";
            SqlCommand cmd2 = new SqlCommand(up2Qry, con);
            cmd2.ExecuteNonQuery();

            Response.Redirect("ViewFeedback.aspx");

        }

        protected void btnfeedbackcancel_Click(object sender, EventArgs e)
        {
            txtfeedback.Text = "";
        }
    }
}