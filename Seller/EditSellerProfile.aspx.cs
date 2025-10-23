using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace MusicalInstruments.Seller
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                fillProfile();
            }
        }
        protected void fillProfile()
        {
            string selSeller = "select * from tbl_seller where seller_id='" + Session["sellerid"] + "'";
            DataTable dtseller = new DataTable();
            SqlDataAdapter adpseller = new SqlDataAdapter(selSeller, con);
            adpseller.Fill(dtseller);
            txtsellereditname.Text = dtseller.Rows[0]["seller_name"].ToString();
            txtsellereditcontact.Text = dtseller.Rows[0]["seller_contact"].ToString();
            txteditacc.Text = dtseller.Rows[0]["seller_accountno"].ToString();

        }

        protected void btnsellerupdate_Click(object sender, EventArgs e)
        {
            if (flpsellereditprofile.HasFile || flpsellereditorg.HasFile || flpsellereditid.HasFile)
            {
                // Handle the first image
                if (flpsellereditprofile.HasFile)
                {
                    string editsellerphoto = Path.GetFileName(flpsellereditprofile.PostedFile.FileName);
                    flpsellereditprofile.SaveAs(Server.MapPath("../Assests/Music/" + editsellerphoto));

                    // Update database with the first image
                    string up = "update tbl_seller set seller_name='" + txtsellereditname.Text + "',seller_contact='" + txtsellereditcontact.Text + "',seller_photo='" + editsellerphoto + "',seller_accountno='" + txteditacc.Text + "' where seller_id='" + Session["sellerid"] + "'";
                    SqlCommand cmd = new SqlCommand(up, con);
                    cmd.ExecuteNonQuery();
                }

                // Handle the second image
                if (flpsellereditorg.HasFile)
                {
                    string editsellerorg = Path.GetFileName(flpsellereditorg.PostedFile.FileName);
                    flpsellereditorg.SaveAs(Server.MapPath("../Assests/Music/" + editsellerorg));

                    // Update database with the second image
                    string up2 = "update tbl_seller set seller_name='" + txtsellereditname.Text + "',seller_contact='" + txtsellereditcontact.Text + "',seller_proof1='" + editsellerorg + "',seller_accountno='" + txteditacc.Text + "' where seller_id='" + Session["sellerid"] + "'";
                    SqlCommand cmd2 = new SqlCommand(up2, con);
                    cmd2.ExecuteNonQuery();
                }

                // Handle the third image
                if (flpsellereditid.HasFile)
                {
                    string editselleidentity = Path.GetFileName(flpsellereditid.PostedFile.FileName);
                    flpsellereditid.SaveAs(Server.MapPath("../Assests/Music/" + editselleidentity));

                    // Update database with the third image
                    string up3 = "update tbl_seller set seller_name='" + txtsellereditname.Text + "',seller_contact='" + txtsellereditcontact.Text + "',seller_proof2='" + editselleidentity + "',seller_accountno='" + txteditacc.Text + "' where seller_id='" + Session["sellerid"] + "'";
                    SqlCommand cmd3 = new SqlCommand(up3, con);
                    cmd3.ExecuteNonQuery();
                }
            }
            else
            {
                // Handle the case when no file is uploaded
                string up = "update tbl_seller set seller_name='" + txtsellereditname.Text + "',seller_contact='" + txtsellereditcontact.Text + "',seller_accountno='"+txteditacc.Text+"' where seller_id='" + Session["sellerid"] + "'";
                SqlCommand cmd = new SqlCommand(up, con);
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("ViewSellerProfile.aspx");

        }
    }
}