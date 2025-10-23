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
    public partial class WebForm8 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                

                string selQry = "select * from tbl_feedback where feedback_id='" + Session["feedbackid"] + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);

               txtfeedback.Text = dt.Rows[0]["feedback_content"].ToString();
                

            }
        }

        protected void btnfeedbackpost_Click(object sender, EventArgs e)
        {
            string up = "update tbl_feedback set feedback_content='" + txtfeedback.Text + "',feedback_date=GETDATE() where feedback_id='" + Session["feedbackid"] + "'";
            SqlCommand cmd = new SqlCommand(up, con);
            cmd.ExecuteNonQuery();
            Response.Redirect("ViewFeedback.aspx");
        }

        protected void btnfeedbackcancel_Click(object sender, EventArgs e)
        {
            txtfeedback.Text = "";
        }
    }
}