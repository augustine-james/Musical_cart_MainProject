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
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillState();
                valuserdistrict.InitialValue = "0";
                valuserdistrict.InitialValue = "0";
                valuserplace.InitialValue = "0";
            }
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string selAdmin = "select * from tbl_admin where admin_email='" + txtuseremail.Text + "'";
            DataTable dtAdmin = new DataTable();
            SqlDataAdapter adpAdmin = new SqlDataAdapter(selAdmin, con);
            adpAdmin.Fill(dtAdmin);

            string selSeller = "select * from tbl_seller where seller_email='" + txtuseremail.Text + "'";
            DataTable dtseller = new DataTable();
            SqlDataAdapter adpseller = new SqlDataAdapter(selSeller, con);
            adpseller.Fill(dtseller);

            string selUser = "select * from tbl_user where user_email='" + txtuseremail.Text + "'";
            DataTable dtUser = new DataTable();
            SqlDataAdapter adpUser = new SqlDataAdapter(selUser, con);
            adpUser.Fill(dtUser);

            if (dtAdmin.Rows.Count > 0 || dtseller.Rows.Count > 0 || dtUser.Rows.Count > 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('E-mail id was already taken');", true);

                txtuseremail.Text = "";
                txtuserpassword.Text = "";
                txtuserconfirm.Text = "";
            }
            else
            {
                string photoname = Path.GetFileName(flpuserphoto.PostedFile.FileName.ToString());
                flpuserphoto.SaveAs(Server.MapPath("../Assests/Music/" + photoname));

                string insQry = "insert into tbl_user(user_name,place_id,user_contact,user_email,user_password,user_gender,user_date,user_photo)values('" + txtusername.Text + "','" + ddluserplace.SelectedValue + "','" + txtusercontact.Text + "','" + txtuseremail.Text + "','" + txtuserpassword.Text + "','" + rbtnusergender.SelectedValue + "',GETDATE(),'" + photoname + "')";
                SqlCommand cmd = new SqlCommand(insQry, con);
                cmd.ExecuteNonQuery();
                txtusername.Text = "";
                txtusercontact.Text = "";
                //txtuseremail.Text = "";
                txtuserpassword.Text = "";
                txtuserconfirm.Text = "";
                rbtnusergender.ClearSelection();
                ddluserdistrict.ClearSelection();
                ddluserplace.ClearSelection();

                string to = txtuseremail.Text; // To address
                string from = "musicmillins@gmail.com"; // From address
                MailMessage message = new MailMessage(from, to);
                string mailbody = "Thank you for reaching us. You have been successfully registered to our website."; // Mail content here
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
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Registered Successfully. Confirmation email has been sent.'); window.location='Login/Login.aspx';", true);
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

           

            ddluserstate.DataSource = dt;
            ddluserstate.DataTextField = "state_name";
            ddluserstate.DataValueField = "state_id";
            ddluserstate.DataBind();

        }
        protected void fillDistrict()
           {
                string selQry = "select * from tbl_district where state_id='" + ddluserstate.SelectedValue + "' ";
                SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                DataTable dt = new DataTable();
                adp.Fill(dt);
                dt.DefaultView.Sort = "district_name ASC";
                dt = dt.DefaultView.ToTable();

                DataRow selectRow = dt.NewRow();
                selectRow["district_id"] = "0"; // Assuming district_id is of type string
                selectRow["district_name"] = "--select--";
                dt.Rows.InsertAt(selectRow, 0);

           

                ddluserdistrict.DataSource = dt;
                ddluserdistrict.DataTextField = "district_name";
                ddluserdistrict.DataValueField = "district_id";
                ddluserdistrict.DataBind();
        }

        protected void fillPlace()
           {
            string selQry = "select * from tbl_place where district_id='" + ddluserdistrict.SelectedValue + "'";
            SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
            DataTable dt = new DataTable();
            adp.Fill(dt);
            dt.DefaultView.Sort = "place_name ASC";
            dt = dt.DefaultView.ToTable();

            DataRow selectRow = dt.NewRow();
            selectRow["place_id"] = "0"; // Assuming district_id is of type string
            selectRow["place_name"] = "--select--";
            dt.Rows.InsertAt(selectRow, 0);

          

            ddluserplace.DataSource = dt;
            ddluserplace.DataTextField = "place_name";
            ddluserplace.DataValueField = "place_id";
            ddluserplace.DataBind();
        }
        protected void btncancel_Click(object sender, EventArgs e)
        {
            txtusername.Text = "";
            txtusercontact.Text = "";
            txtuseremail.Text = "";
            txtuserpassword.Text = "";
            txtuserconfirm.Text = "";
            rbtnusergender.ClearSelection();
            ddluserdistrict.ClearSelection();
            ddluserplace.ClearSelection();
        }

        protected void ddluserdistrict_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillPlace();
        }

        protected void ddluserstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillDistrict();
        }
    }
}