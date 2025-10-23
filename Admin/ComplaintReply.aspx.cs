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
    public partial class WebForm14 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                string selQry = "select * from tbl_complaint where complaint_id='" + Session["cid"] + "'";
                DataTable dt = new DataTable();
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                adp.Fill(dt);
                txtreplytitle.Text = dt.Rows[0]["complaint_title"].ToString();
                txtreplydes.Text = dt.Rows[0]["complaint_description"].ToString();
                //if (dt.Rows.Count > 0)
                //{
                   
                //    lblreplymsg.Text = "Olready appyled";
                //}
            }
        }


        protected void btneditsend_Click(object sender, EventArgs e)
        {
            string upQry = "update tbl_complaint set  complaint_reply='"+txtreplysolution.Text+ "',complaint_status='1',complaint_replydate=GETDATE() where complaint_id='" + Session["cid"] + "'";
            SqlCommand cmd = new SqlCommand(upQry, con);
            cmd.ExecuteNonQuery();
            lblreplymsg.Text = "Complaint replyed";
            Response.Redirect("ComplaintSolved.aspx");
        }

      
    }
}