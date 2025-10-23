using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.DataVisualization;
using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Admin
{
    public partial class WebForm24 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindChart();
            }
        }
        protected void BindChart()
        {
            SqlCommand cmd = new SqlCommand(@"SELECT instr.instrument_name, COUNT(*) AS TotalOrders 
                                               FROM tbl_cart AS cart
                                               INNER JOIN tbl_instrument AS instr ON cart.instrument_id = instr.instrument_id
                                               WHERE cart.cart_paymentstatus = 1
                                               GROUP BY instr.instrument_name", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();

            con.Open();
            da.Fill(dt);
            con.Close();

            // Bind data to the chart
            Chart1.DataSource = dt;
            Chart1.Series["Series1"].XValueMember = "instrument_name";
            Chart1.Series["Series1"].YValueMembers = "TotalOrders";
            Chart1.DataBind();
        }
    }
}