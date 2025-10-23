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
    public partial class WebForm15 : System.Web.UI.Page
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
            SqlCommand cmd = new SqlCommand(@"SELECT c.category_name, COUNT(*) AS TotalOrders 
                                               FROM tbl_cart AS cart
                                               INNER JOIN tbl_instrument AS instr ON cart.instrument_id = instr.instrument_id
                                               INNER JOIN tbl_brand AS brand ON instr.brand_id = brand.brand_id
                                               INNER JOIN tbl_category AS c ON brand.category_id = c.category_id
                                               WHERE cart.cart_paymentstatus = 1
                                               GROUP BY c.category_name", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();

            con.Open();
            da.Fill(dt);
            con.Close();

            // Bind data to the chart
            Chart1.DataSource = dt;
            Chart1.Series["Series1"].XValueMember = "category_name";
            Chart1.Series["Series1"].YValueMembers = "TotalOrders";
            Chart1.DataBind();
        }

        
    }
}