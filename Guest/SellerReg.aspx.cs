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
using System.IO;

namespace MusicalInstruments.Guest
{

    public partial class WebForm3 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillState();
                valsellerstate.InitialValue = "0";
                valsellerdistrict.InitialValue = "0";
                valsellerplace.InitialValue = "0";
            }
        }

        protected void btnsellerreg_Click(object sender, EventArgs e)
        {
            string selAdmin = "select * from tbl_admin where admin_email='" + txtselleremail.Text + "'";
            DataTable dtAdmin = new DataTable();
            SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            adpAdmin.Fill(dtAdmin);

            string selSeller = "select * from tbl_seller where seller_email='" + txtselleremail.Text + "'";
            DataTable dtseller = new DataTable();
            SqlDataAdapter adpseller = new SqlDataAdapter(selSeller, con);
            adpseller.Fill(dtseller);

            string selUser = "select * from tbl_user where user_email='" + txtselleremail.Text + "'";
            DataTable dtUser = new DataTable();
            SqlDataAdapter adpUser = new SqlDataAdapter(selUser, con);
            adpUser.Fill(dtUser);

            if (dtAdmin.Rows.Count > 0 || dtseller.Rows.Count > 0 || dtUser.Rows.Count > 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('E-mail id was already taken');", true);

                txtselleremail.Text = "";
                txtsellerpwd.Text = "";
                txtsellerconpassword.Text = "";
            }
            else
            {
                string photoname1 = Path.GetFileName(flpsellerphoto.PostedFile.FileName.ToString());
                flpsellerphoto.SaveAs(Server.MapPath("../Assests/Music/" + photoname1));

                string photoname2 = Path.GetFileName(flpsellerproof1.PostedFile.FileName.ToString());
                flpsellerproof1.SaveAs(Server.MapPath("../Assests/Music/" + photoname2));

                string photoname3 = Path.GetFileName(flpsellerproof2.PostedFile.FileName.ToString());
                flpsellerproof2.SaveAs(Server.MapPath("../Assests/Music/" + photoname3));

                string insQry = "insert into tbl_seller(seller_name,place_id,seller_contact,seller_email,seller_password,seller_photo,seller_proof1,seller_proof2,seller_date,seller_accountno)values('" + txtsellername.Text + "','" + ddlsellerplace.SelectedValue + "','" + txtsellercontact.Text + "','" + txtselleremail.Text + "','" + txtsellerpwd.Text + "','" + photoname1 + "','" + photoname2 + "','" + photoname3 + "',GETDATE(),'" + txtaccno.Text + "')";
                SqlCommand cmd = new SqlCommand(insQry, con);
                cmd.ExecuteNonQuery();
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Registered Successfully, Please wait for the Verification.');", true);

               
                txtsellername.Text = "";
                txtsellercontact.Text = "";
                //txtselleremail.Text = "";
                txtsellerpwd.Text = "";
                txtsellerconpassword.Text = "";
                txtaccno.Text = "";
                ddlsellerdistrict.ClearSelection();
                ddlsellerplace.ClearSelection();

                string to = txtselleremail.Text; // To address
                string from = "musicmillins@gmail.com"; // From address
                MailMessage message = new MailMessage(from, to);
                string mailbody = "Thank you for reaching us. You have been successfully registered to our website. Kindly, Please wait the verification is under process."; // Mail content here
                message.Subject = "Registered"; // Mail subject
                message.Body = mailbody;
                message.BodyEncoding = Encoding.UTF8;
                message.IsBodyHtml = true;
                SmtpClient client = new SmtpClient("smtp.gmail.com", 587); // Gmail SMTP
                System.Net.NetworkCredential basicCredential1 = new System.Net.NetworkCredential("musicmillins@gmail.com", "jedy omnw ytey pnni");
                client.EnableSsl = true;
                client.UseDefaultCredentials = false;
                client.Credentials = basicCredential1;
                try
                {
                    client.Send(message);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Registered Successfully. Please Wait for the verification.'); window.location='Login/Login.aspx';", true);
                }
                catch (Exception ex)
                {
                    throw ex;
                }


            }
           
        }
        protected void fillState()
        {
            string selQry = "select * from tbl_state";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "state_name ASC";
            dt = dt.DefaultView.ToTable();


            DataRow selectRow = dt.NewRow();
            selectRow["state_id"] = "0"; // Assuming district_id is of type string
            selectRow["state_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddlsellerstate.DataSource = dt;
            ddlsellerstate.DataTextField = "state_name";
            ddlsellerstate.DataValueField = "state_id";
            ddlsellerstate.DataBind();

        }
        protected void fillDistrict()
        {

            string selQry = "select * from tbl_district where state_id='" + ddlsellerstate.SelectedValue + "' ";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "district_name ASC";
            dt = dt.DefaultView.ToTable();

            DataRow selectRow = dt.NewRow();
            selectRow["district_id"] = "0"; // Assuming district_id is of type string
            selectRow["district_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

            ddlsellerdistrict.DataSource = dt;
            ddlsellerdistrict.DataTextField = "district_name";
            ddlsellerdistrict.DataValueField = "district_id";
            ddlsellerdistrict.DataBind();
        }
        protected void fillPlace()
        {
            string selQry = "select * from tbl_place where district_id='" + ddlsellerdistrict.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "place_name ASC";
            dt = dt.DefaultView.ToTable();

            DataRow selectRow = dt.NewRow();
            selectRow["place_id"] = "0"; // Assuming district_id is of type string
            selectRow["place_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);


            ddlsellerplace.DataSource = dt;
            ddlsellerplace.DataTextField = "place_name";
            ddlsellerplace.DataValueField = "place_id";
            ddlsellerplace.DataBind();
        }
        protected void btnsellercancel_Click(object sender, EventArgs e)
        {
            txtsellername.Text = "";
            txtsellercontact.Text = "";
            txtselleremail.Text = "";
            txtsellerpwd.Text = "";
            txtsellerconpassword.Text = "";
            ddlsellerdistrict.ClearSelection();
            ddlsellerplace.ClearSelection();
        }
     
        protected void ddlsellerdistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillPlace();
        }

        protected void ddlsellerstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillDistrict();
        }
    }
}