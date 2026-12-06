using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;

namespace selfregistration
{
    public partial class LoginPage : System.Web.UI.Page
    {
        public SqlConnection con;
        protected void Page_Load(object sender, EventArgs e)
        {
            string str = ConfigurationManager.ConnectionStrings["myconnection"].ConnectionString.ToString();
            con = new SqlConnection(str);
        }

        protected void BtnGuest_Click(object sender, EventArgs e)
        {
            string fullname = txtusername.Text.Trim();
            string password = txtpassword.Text;
            try
            {
                con.Open();
                string query = @"SELECT COUNT(*)
                     FROM Registration
                     WHERE FullName = @fullname
                     AND Password = @password";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@fullname",
                        SqlDbType.VarChar, 20).Value = fullname;

                    cmd.Parameters.Add("@password",
                        SqlDbType.VarChar, 10).Value = password;

                    int result = Convert.ToInt32(cmd.ExecuteScalar());

                    if (result > 0)
                    {
                        Response.Redirect("sevasetu.html", false);
                        Context.ApplicationInstance.CompleteRequest();
                    }
                    else
                    {
                        lblmsg.Text = "Invalid Username or Password";
                    }
                }
            }
            catch (Exception ex)
            {
                lblmsg.Text = "Login error: " + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }

        protected void BtnRegisttation_Click(object sender, EventArgs e)
        {
            Response.Redirect("RegistrationPage.aspx");
        }
    }
}
