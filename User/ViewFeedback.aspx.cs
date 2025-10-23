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
    public partial class WebForm16 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillFeedback();
            }
        }
        protected void fillFeedback()
        { 
            string selQry = "select * from tbl_feedback f inner join tbl_payment p on p.payment_id=f.payment_id inner join tbl_cart c on c.cart_id=p.cart_id inner join tbl_instrument i on i.instrument_id=c.instrument_id where user_id='"+Session["userid"]+ "' and feedback_status='1'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdorders.DataSource = dt;
            grdorders.DataBind();
        }

        protected void grdorders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ed")
            {
                Session["feedbackid"] = e.CommandArgument.ToString();
                Response.Redirect("FeedbackEdit.aspx");

            }
           
        }

        protected void grdorders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdorders.PageIndex = e.NewPageIndex;
            this.fillFeedback();
        }
    }
}