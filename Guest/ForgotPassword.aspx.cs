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

namespace MusicalInstruments.Guest
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string password = GenerateZigzagPassword();

            // Send the password to the provided email address
            SendPasswordToEmail(txtforgotemail.Text, password);
        }
        private string GenerateZigzagPassword()
        {
            //Random random = new Random();
            //StringBuilder passwordBuilder = new StringBuilder();

            //// Generate 8 random digits and append them to the passwordBuilder
            //for (int i = 0; i < 8; i++)
            //{
            //    passwordBuilder.Append(random.Next(0, 10)); // Append a random digit (0-9)
            //}

            //return passwordBuilder.ToString();
            Random random = new Random();
            StringBuilder passwordBuilder = new StringBuilder();

            // Generate 4 random digits and 4 random characters and append them alternately
            for (int i = 0; i < 4; i++)
            {
                // Append a random digit (0-9)
                passwordBuilder.Append(random.Next(0, 10));

                // Append a random uppercase letter (ASCII 65-90)
                passwordBuilder.Append((char)random.Next(65, 91));
            }

            // Shuffle the characters in the passwordBuilder
            for (int i = passwordBuilder.Length - 1; i > 0; i--)
            {
                int swapIndex = random.Next(0, i + 1);
                char temp = passwordBuilder[swapIndex];
                passwordBuilder[swapIndex] = passwordBuilder[i];
                passwordBuilder[i] = temp;
            }

            return passwordBuilder.ToString();
        }
        private void SendPasswordToEmail(string email, string password)
        {

            UpdatePasswordInDatabase(email, password);

            string to = txtforgotemail.Text; // To address
            string from = "musicmillins@gmail.com"; // From address
            MailMessage message = new MailMessage(from, to);
            string mailbody = "Your new password is : " + password; // Mail content here
            message.Subject = "New Password"; // Mail subject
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
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Password sent Successfully. please check your mail'); window.location='Login/Login.aspx';", true);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }


        private void UpdatePasswordInDatabase(string email, string password)
        {
            using (SqlConnection con = new SqlConnection("Data Source=I_AM_AUGUSTINE;Initial Catalog=db_music;Integrated Security=True"))
            {
                // Check if the email exists in tbl_user
                string userCheckQuery = "SELECT COUNT(*) FROM tbl_user WHERE user_email = @Email";

                string sellerCheckQuery = "SELECT COUNT(*) FROM tbl_seller WHERE seller_email = @Email";

                string adminCheckQuery = "SELECT COUNT(*) FROM tbl_admin WHERE admin_email = @Email";

                using (SqlCommand userCmd = new SqlCommand(userCheckQuery, con))
                using (SqlCommand sellerCmd = new SqlCommand(sellerCheckQuery, con))
                using (SqlCommand adminCmd = new SqlCommand(adminCheckQuery, con))
                {
                    userCmd.Parameters.AddWithValue("@Email", email);
                    sellerCmd.Parameters.AddWithValue("@Email", email);
                    adminCmd.Parameters.AddWithValue("@Email", email);

                    con.Open();

                    // Execute queries to check if email exists in either tbl_user or tbl_seller
                    int userCount = (int)userCmd.ExecuteScalar();
                    int sellerCount = (int)sellerCmd.ExecuteScalar();
                    int adminCount = (int)adminCmd.ExecuteScalar();

                    if (userCount == 0 && sellerCount == 0 && adminCount == 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('You are not registared!!');", true);
                        return; 
                    }
                    if (userCount > 0)
                    {
                        string userUpdateQuery = "UPDATE tbl_user SET user_password = @Password WHERE user_email = @Email";
                        using (SqlCommand userUpdateCmd = new SqlCommand(userUpdateQuery, con))
                        {
                            userUpdateCmd.Parameters.AddWithValue("@Password", password);
                            userUpdateCmd.Parameters.AddWithValue("@Email", email);
                            userUpdateCmd.ExecuteNonQuery();
                        }
                    }
                    if (sellerCount > 0)
                    {
                        string sellerUpdateQuery = "UPDATE tbl_seller SET seller_password = @Password WHERE seller_email = @Email";
                        using (SqlCommand sellerUpdateCmd = new SqlCommand(sellerUpdateQuery, con))
                        {
                            sellerUpdateCmd.Parameters.AddWithValue("@Password", password);
                            sellerUpdateCmd.Parameters.AddWithValue("@Email", email);
                            sellerUpdateCmd.ExecuteNonQuery();
                        }
                    }
                    if (adminCount > 0)
                    {
                        string adminUpdateQuery = "UPDATE tbl_admin SET admin_password = @Password WHERE admin_email = @Email";
                        using (SqlCommand adminUpdateCmd = new SqlCommand(adminUpdateQuery, con))
                        {
                            adminUpdateCmd.Parameters.AddWithValue("@Password", password);
                            adminUpdateCmd.Parameters.AddWithValue("@Email", email);
                            adminUpdateCmd.ExecuteNonQuery();
                        }
                    }
                }
            }
        }
    }
}