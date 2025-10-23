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
    public partial class WebForm6 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            if (!IsPostBack)
            {
                    string selQry = "select * from tbl_instrument where instrument_id='" + Session["instrumentid"] + "'";
                    DataTable dt = new DataTable();
                    SqlDataAdapter adp = new SqlDataAdapter(selQry, con);
                    adp.Fill(dt);
                    txteditinstrament.Text = dt.Rows[0]["instrument_name"].ToString();
                    txteditinstrumentprice.Text = dt.Rows[0]["instrument_price"].ToString();
                    txteditinstrumentdes.Text = dt.Rows[0]["instrument_description"].ToString();
                txt_editdeliverycharge.Text = dt.Rows[0]["delivery_charge"].ToString();
            }    
        }

        protected void btninstrumentsave_Click(object sender, EventArgs e)
        {
            if (flpeditinstrumentimg1.HasFile )
            {
                // Handle the first image
                if (flpeditinstrumentimg1.HasFile)
                {
                    string editinstrumentimg = Path.GetFileName(flpeditinstrumentimg1.PostedFile.FileName);
                    flpeditinstrumentimg1.SaveAs(Server.MapPath("../Assests/Music/" + editinstrumentimg));

                    // Update database with the first image
                    string up = "update tbl_instrument set instrument_name='" + txteditinstrament.Text + "',instrument_price='" + txteditinstrumentprice.Text + "',instrument_image1='" + editinstrumentimg + "', instrument_description='" + txteditinstrumentdes.Text + "' , delivery_charge='" + txt_editdeliverycharge.Text + "' where instrument_id='" + Session["instrumentid"] + "'";
                    SqlCommand cmd = new SqlCommand(up, con);
                    cmd.ExecuteNonQuery();
                }
                
            }
            else
            {
                // Handle the case when no file is uploaded
                string up = "update tbl_instrument set instrument_name='" + txteditinstrament.Text + "',instrument_price='" + txteditinstrumentprice.Text + "', instrument_description='" + txteditinstrumentdes.Text + "', delivery_charge='" + txt_editdeliverycharge.Text + "' where instrument_id='" + Session["instrumentid"] + "'";
                SqlCommand cmd = new SqlCommand(up, con);
                cmd.ExecuteNonQuery();
            }
            Response.Redirect("InstrumentsView.aspx");
        }
        protected void btninstrumentcancel_Click(object sender, EventArgs e)
        {
            txteditinstrament.Text = "";
            txteditinstrumentdes.Text = "";
            txteditinstrumentprice.Text = "";
            txt_editdeliverycharge.Text = "";
        }
    }
}