using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Net.Mail;
using System.Data.SqlClient;
using System.Data;

namespace MusicalInstruments.Admin
{
    public partial class WebForm9 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillGrid();
            }
        }
        protected void fillGrid()
        {
            string selQry = "select * from tbl_seller u inner join tbl_place p on u.place_id=p.place_id inner join tbl_district d on d.district_id = p.district_id inner join tbl_state t on t.state_id=d.state_id where u.seller_status='0'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            grdseller.DataSource = dt;
            grdseller.DataBind();
        }

        protected void grdseller_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ac")
            {
                int accID = Convert.ToInt32(e.CommandArgument.ToString());
                string upQry = "update tbl_seller set seller_status='1' where seller_id= '" + accID + "'";
                SqlCommand cmd = new SqlCommand(upQry, con);
                cmd.ExecuteNonQuery();

                string emailQuery = "SELECT seller_email FROM tbl_seller WHERE seller_id = '" + accID + "'";
                SqlCommand emailCmd = new SqlCommand(emailQuery, con);
                string sellerEmail = emailCmd.ExecuteScalar().ToString();

                // Send the confirmation email
                string to = sellerEmail;
                string from = "musicmillins@gmail.com";
                MailMessage message = new MailMessage(from, to);
                string mailbody = "Your verification has been successfully completed. You can Login now using your email and password";
                message.Subject = "Verification Completed";
                message.Body = mailbody;
                message.BodyEncoding = Encoding.UTF8;
                message.IsBodyHtml = true;
                SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
                System.Net.NetworkCredential basicCredential1 = new System.Net.NetworkCredential("musicmillins@gmail.com", "jedy omnw ytey pnni");
                client.EnableSsl = true;
                client.UseDefaultCredentials = false;
                client.Credentials = basicCredential1;
                try
                {
                    client.Send(message);
                    // Show a success message after sending the email
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Seller verified successfully. Confirmation email has been sent.');", true);
                }
                catch (Exception ex)
                {
                    throw ex;
                }

                fillGrid();
            }
            if (e.CommandName == "rej")
            {
                int rejID = Convert.ToInt32(e.CommandArgument.ToString());
                string upQry = "update tbl_seller set seller_status='2' where seller_id= '" + rejID + "'";

                SqlCommand cmd = new SqlCommand(upQry, con);
                cmd.ExecuteNonQuery();


                string emailQuery = "SELECT seller_email FROM tbl_seller WHERE seller_id = '" + rejID + "'";
                SqlCommand emailCmd = new SqlCommand(emailQuery, con);
                string sellerEmail = emailCmd.ExecuteScalar().ToString();

                // Send the confirmation email
                string to = sellerEmail;
                string from = "musicmillins@gmail.com";
                MailMessage message = new MailMessage(from, to);
                string mailbody = "You are Rejected, Your proofs are not convincing.";
                message.Subject = "Verification Rejected";
                message.Body = mailbody;
                message.BodyEncoding = Encoding.UTF8;
                message.IsBodyHtml = true;
                SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
                System.Net.NetworkCredential basicCredential1 = new System.Net.NetworkCredential("musicmillins@gmail.com", "jedy omnw ytey pnni");
                client.EnableSsl = true;
                client.UseDefaultCredentials = false;
                client.Credentials = basicCredential1;
                try
                {
                    client.Send(message);
                    // Show a success message after sending the email
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Seller Rejected successfully. Email has been sent.');", true);
                }
                catch (Exception ex)
                {
                    throw ex;
                }

                fillGrid();
            }
            if (e.CommandName == "view")
            {
                Session["sid"] = e.CommandArgument.ToString();
                Response.Redirect("ViewSellerProof1.aspx");
            }
            if (e.CommandName == "view1")
            {
                Session["sid"] = e.CommandArgument.ToString();
                Response.Redirect("ViewSellerProof2.aspx");
            }
        }

        protected void grdseller_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grdseller.PageIndex = e.NewPageIndex;
            this.fillGrid();
        }
    }
}