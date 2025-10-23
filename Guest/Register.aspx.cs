using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Guest
{
    public partial class WebForm7 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnstkhldrsubmit_Click(object sender, EventArgs e)
        {
            if (RadioButtonList1.SelectedValue == "User")
            {
               
                Response.Redirect("userReg.aspx");
            }
            else if (RadioButtonList1.SelectedValue == "Seller")
            {
                Response.Redirect("SellerReg.aspx");
            }
        }
    }
}