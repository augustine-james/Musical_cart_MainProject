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
    public partial class WebForm17 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillOrders();
                string selQry = "SELECT * FROM tbl_payment p " +
                           "INNER JOIN tbl_cart c ON p.cart_id = c.cart_id " +
                           "INNER JOIN tbl_user u ON u.user_id = c.user_id " +
                           "INNER JOIN tbl_instrument i ON i.instrument_id = c.instrument_id " +
                           "INNER JOIN tbl_seller s ON s.seller_id = i.seller_id " +
                           "INNER JOIN tbl_brand b ON b.brand_id = i.brand_id " +
                           "INNER JOIN tbl_category r ON r.category_id = b.category_id " +
                           "WHERE cart_paymentstatus = '1'";
                SqlCommand cmd = new SqlCommand(selQry, con);
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adp.Fill(dt);

                grdreport1.DataSource = dt;
                grdreport1.DataBind();
            }
        }
        protected void fillOrders()
        {
            string[] formats = { "yyyy-MM-dd", "yyyy/MM/dd", "MM/dd/yyyy" }; // Add more formats if needed

            DateTime fromDate;
            DateTime toDate;
            if (!DateTime.TryParseExact(txtfrom.Text, formats, System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out fromDate) ||
                !DateTime.TryParseExact(txtto.Text, formats, System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out toDate))
            {
                // Handle parsing failure (e.g., show an error message)
                // Example: Response.Write("Invalid date format.");
                return;
            }

            string selQry = "SELECT * FROM tbl_payment p " +
                            "INNER JOIN tbl_cart c ON p.cart_id = c.cart_id " +
                            "INNER JOIN tbl_user u ON u.user_id = c.user_id " +
                            "INNER JOIN tbl_instrument i ON i.instrument_id = c.instrument_id " +
                            "INNER JOIN tbl_seller s ON s.seller_id = i.seller_id " +
                            "INNER JOIN tbl_brand b ON b.brand_id = i.brand_id " +
                            "INNER JOIN tbl_category r ON r.category_id = b.category_id " +
                            "WHERE cart_paymentstatus = '1' AND " +
                            "payment_date BETWEEN @FromDate AND @ToDate";

            SqlCommand cmd = new SqlCommand(selQry, con);

            cmd.Parameters.AddWithValue("@FromDate", fromDate);
            cmd.Parameters.AddWithValue("@ToDate", toDate);

            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            adp.Fill(dt);

            grdreport1.DataSource = dt;
            grdreport1.DataBind();
        }

        protected void btnoerdersget_Click(object sender, EventArgs e)
        {
            fillOrders();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("ReportDaywiseOrders.aspx");
        }
    }
}