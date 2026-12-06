using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Data.SqlTypes;
using System.Globalization;

namespace selfregistration
{
    public partial class RegistrationPage : System.Web.UI.Page
    {
        public SqlConnection con;
        protected void Page_Load(object sender, EventArgs e)
        {
            string str = ConfigurationManager.ConnectionStrings["myconnection"].ConnectionString.ToString();
            con = new SqlConnection(str);
        }

      
        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            string fullname = txtFullName.Text.Trim();
            string mobile = txtMobile.Text;
            string district = ddldistrict.SelectedValue;
            string policestation = ddlPS.SelectedValue;
            string block = ddlblock.SelectedValue;
            string anchal = ddlanchal.SelectedValue;
            string village = ddlvillage.SelectedValue;
            string pincode = txtPin.Text;
            string landmark = txtLandmark.Text.Trim();
            DateTime dob;
            if (!DateTime.TryParseExact(txtDOB.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, out dob))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertscript", "alert('Invalid Date of Birth format! Use dd/MM/yyyy');", true);
                return;
            }
            string skill = ddlskill.SelectedValue;
            string Experiance = txtExperience.Text;
            string adhar = txtadhar.Text.Trim();
            string password = "sevasetu";

            Byte[] bytes;
            try
            {
                con.Open();
                string query = @"insert into Registration (FullName,MobileNo,Image,District,PoliceStation,Block,Anchal,
                                VillageName,PinCode,LandMark,DOB,Skill,Experiance,AdharNo,password) 
                                values(@FullName,@MobileNo,@Image,@District,@PoliceStation,@Block,@Anchal,
                                @VillageName,@PinCode,@LandMark,@DOB,@Skill,@Experiance,@AdharNo,@password)";
                using (SqlCommand insertregistration = new SqlCommand(query, con))
                {

                    int maxSize = 2 * 1024 * 1024; // 2MB
                    if (ImageFileUpload.PostedFile.ContentLength > maxSize)
                    {

                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertscript",
                            "alert('Image size must be less than 2 MB');", true);
                        return;
                    }

                    string filename = Path.GetFileName(ImageFileUpload.PostedFile.FileName);
                    string filepath = "~/serviceimage/" + filename;
                    string ext = System.IO.Path.GetExtension(ImageFileUpload.FileName).ToLower();
                    string[] allowedExt = { ".jpg", ".jpeg", ".gif" };

                    if (!allowedExt.Contains(ext))
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertscript",
                            "alert('Upload JPG, JPEG or GIF only!');", true);
                        return;
                    }
                    ImageFileUpload.PostedFile.SaveAs(Server.MapPath(filepath));
                    using (BinaryReader br = new BinaryReader(ImageFileUpload.PostedFile.InputStream))
                    {
                        bytes = br.ReadBytes(ImageFileUpload.PostedFile.ContentLength);
                    }

                    insertregistration.Parameters.Add("@FullName", SqlDbType.VarChar, 20).Value = fullname;
                    insertregistration.Parameters.Add("@MobileNo", SqlDbType.VarChar, 10).Value = mobile;
                    insertregistration.Parameters.Add("@Image", SqlDbType.VarBinary, maxSize).Value = bytes;
                    insertregistration.Parameters.Add("@District", SqlDbType.VarChar, 10).Value = district;
                    insertregistration.Parameters.Add("@PoliceStation", SqlDbType.VarChar, 10).Value = policestation;
                    insertregistration.Parameters.Add("@Block", SqlDbType.VarChar, 10).Value = block;
                    insertregistration.Parameters.Add("@Anchal", SqlDbType.VarChar, 10).Value = anchal;
                    insertregistration.Parameters.Add("@VillageName", SqlDbType.VarChar, 10).Value = village;
                    insertregistration.Parameters.Add("@PinCode", SqlDbType.Char, 10).Value = pincode;
                    insertregistration.Parameters.Add("@LandMark", SqlDbType.VarChar, maxSize).Value = fullname;
                   
                    if (dob < SqlDateTime.MinValue.Value || dob > SqlDateTime.MaxValue.Value)
                    {
                        insertregistration.Parameters.AddWithValue("@DOB", DBNull.Value);
                    }
                    else
                    {
                        insertregistration.Parameters.Add("@DOB", SqlDbType.DateTime).Value = dob;
                    }
                    insertregistration.Parameters.Add("@Skill", SqlDbType.VarChar, 20).Value = skill;
                    insertregistration.Parameters.Add("@Experiance", SqlDbType.VarChar, 20).Value = Experiance;
                    insertregistration.Parameters.Add("@AdharNo", SqlDbType.Char, 10).Value = adhar;
                    insertregistration.Parameters.Add("@password", SqlDbType.VarChar, 10).Value = password;
                    //insertregistration.CommandType = CommandType.StoredProcedure;
                    int result = insertregistration.ExecuteNonQuery();

                    if (result > 0)
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(),
                            "success", "alert('Registration successful');", true);
                    }
                }

            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(),
                    "error", "alert('" +
                    System.Web.HttpUtility.JavaScriptStringEncode(ex.Message) +
                    "');", true);
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }
    }
}