<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrationPage.aspx.cs" Inherits="selfregistration.RegistrationPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <link href="Content/bootstrap.css" rel="stylesheet" />
    <script src="Scripts/jquery-3.4.1.js"></script>
    <link href="Content/registtration2.css" rel="stylesheet" />
    <link href="Content/jquery-ui.css" rel="stylesheet" />
    <script src="Scripts/jquery-ui.min.js"></script>
   <script type="text/javascript">
       $(document).ready(function () {
           $("#<%= ImageFileUpload.ClientID %>").change(function () {
                var input = this;
                if (input.files && input.files[0]) {
                    var reader = new FileReader();
                    reader.onload = function (e) {

                        $("#<%=Image.ClientID %>").show();
                         $("#<%=Image.ClientID %>").attr("src", e.target.result);
                    }
                    reader.readAsDataURL(input.files[0]);
                }
           });

           $("#<%=BtnSubmit.ClientID%>").click(function () {

               if ($("#<%=txtFullName.ClientID%>").val().trim() === "") {
                alert("Please Enter Your Name.");
                    $("#<%=txtFullName.ClientID%>").focus();
                    return false;
               }

               var phone = $("#<%=txtMobile.ClientID%>").val().trim();
               var phoneReg = /^[0-9]{10}$/;

               if (phone === "") {
                   alert("Please Enter Your Mobile Number.");
                   $("#<%=txtMobile.ClientID%>").focus();
                return false;
            }

            if (!phoneReg.test(phone)) {
                alert("Please Enter 10-digit phone number.");
                $("#<%=txtMobile.ClientID%>").focus();
                return false;
               }

               if ($("#<%=ddlvillage.ClientID%>").val() === "0") {
                alert("Please select Your Village.");
                    $("#<%=ddlvillage.ClientID%>").focus();
                    return false;
               }

               var pincode = $("#<%=txtPin.ClientID%>").val().trim();
               var pincodeReg = /^[0-9]{6}$/;

               if (pincode === "") {
                   alert("Please Enter Your PinCode.");
                   $("#<%=txtPin.ClientID%>").focus();
                   return false;
               }

               if (!pincodeReg.test(pincode)) {
                   alert("Please Enter 6-digit PinCode.");
                   $("#<%=txtPin.ClientID%>").focus();
                    return false;
                }

               if ($("#<%=txtLandmark.ClientID%>").val().trim() === "") {
                alert("Please Enter Your Land Mark.");
                    $("#<%=txtLandmark.ClientID%>").focus();
                    return false;
                }

               if ($("#<%=ddlskill.ClientID%>").val() === "0") {
                alert("Please select Your Skill.");
                   $("#<%=ddlskill.ClientID%>").focus();
                   return false;
               }

           });
       });

       $(function () {
            $("#<%=txtDOB.ClientID%>").datepicker({
                dateFormat: "dd-mm-yy",
                changeMonth: true,
                changeYear: true,
                showAnim: "slideDown"
            });
        });
   </script>
</head>
<body>
   
    <form id="form1" runat="server">

        <div class="signup-container">

        <div class="signup-card">

            <div class="signup-header">
                <h2>Sign Up</h2>
                <p>Please fill in this form to create an account!</p>
            </div>

            <hr />

            <!-- Personal Details -->
            <h4>Personal Details</h4>

            <div class="row">

                <div class="col-sm-8">
                    <div class="form-group">
                        <label>Full Name</label>
                        <%--<input id="txtFullName" type="text" Class="form-control" placeholder="Full Name" />--%>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Mobile</label>
                        <%--<input id="txtMobile" type="text" Class="form-control" placeholder="Mobile Number" />--%>
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

                <div class="col-sm-4">
                    <label>Upload Photo</label>
                    <div class="photo-box">
                        <asp:Image ID="Image" runat="server" Width="120px" Height="120px" />
                        <!--<asp:FileUpload ID="FileUpload1" runat="server" />-->
                         <asp:FileUpload ID="ImageFileUpload" runat="server" />
                    </div>
                </div>

            </div>

            <hr />

            <!-- Address Details -->
            <h4>Address Details</h4>

            <div class="form-group">
                <label>Address</label>
                <!--<asp:TextBox ID="txtAddress" runat="server"
                             CssClass="form-control" placeholder="House / Street / Address" />-->
            </div>

            <div class="row">

                <div class="col-sm-4 form-group">
                    <label>District</label>
                   <asp:DropDownList ID="ddldistrict" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="-----Select District-----" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Purbo Medinipur"></asp:ListItem>
                                    <asp:ListItem Text="Paschim Medinipur"></asp:ListItem>
                                    <asp:ListItem Text="Malda"></asp:ListItem>
                                    <asp:ListItem Text="Bardhaman"></asp:ListItem>
                                    
                                </asp:DropDownList>
                </div>

                <div class="col-sm-4 form-group">
                    <label>Police Station</label>
                   
                     <asp:DropDownList ID="ddlPS" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="-----Select PS-----" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Egra PS"></asp:ListItem>
                                    <asp:ListItem Text="Contai Ps"></asp:ListItem>
                                    <asp:ListItem Text="Bhupatinagar Ps"></asp:ListItem>
                                    <asp:ListItem Text="Ramnagar Ps"></asp:ListItem>
                                    
                                </asp:DropDownList>
                </div>

                <div class="col-sm-4 form-group">
                    <label>Block/Municipality</label>
                   
                     <asp:DropDownList ID="ddlblock" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="-----Select Block-----" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Egra PS"></asp:ListItem>
                                    <asp:ListItem Text="Contai Ps"></asp:ListItem>
                                    <asp:ListItem Text="Bhupatinagar Ps"></asp:ListItem>
                                    <asp:ListItem Text="Ramnagar Ps"></asp:ListItem>
                                    
                                </asp:DropDownList>
                </div>

                <div class="col-sm-4 form-group">
                    <label>Anchal/GP</label>
                   
                    <asp:DropDownList ID="ddlanchal" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="-----Select Anchal-----" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Jukhiya"></asp:ListItem>
                                    <asp:ListItem Text="Contai"></asp:ListItem>
                                    <asp:ListItem Text="Egra"></asp:ListItem>
                                    <asp:ListItem Text="Haria"></asp:ListItem>
                                    
                                </asp:DropDownList>
                </div>

                <div class="col-sm-4 form-group">
                    <label>Village Name</label>
                   
                     <asp:DropDownList ID="ddlvillage" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="-----Select Village-----" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Madhakhali"></asp:ListItem>
                                    <asp:ListItem Text="Banudebpur"></asp:ListItem>
                                    <asp:ListItem Text="Etabariya"></asp:ListItem>
                                    
                                </asp:DropDownList>
                </div>

                <div class="col-sm-4 form-group">
                    <label>PIN Code</label>
                   <asp:TextBox ID="txtPin" runat="server" CssClass="form-control"></asp:TextBox>
                    
                </div>

                <div class="col-sm-6 form-group">
                    <label>Landmark</label>
                     <asp:TextBox ID="txtLandmark" runat="server" CssClass="form-control"></asp:TextBox>
                   
                </div>

                <div class="col-sm-6 form-group">
                    <label>Date of Birth</label>
                    <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control"></asp:TextBox>
                    
                </div>

            </div>

            <hr />

            <!-- Professional Details -->
            <h4>Professional Details</h4>

            <div class="row">

                <div class="col-sm-6 form-group">
                    <label>I am Skilled at this Work</label>
                   
                    <asp:DropDownList ID="ddlskill" runat="server" CssClass="form-control">
                                    <asp:ListItem Text="-----SELECT-----" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Carpenter"></asp:ListItem>
                                    <asp:ListItem Text="Electician"></asp:ListItem>
                                    <asp:ListItem Text="Priest"></asp:ListItem>
                                    <asp:ListItem Text="Computer Technician"></asp:ListItem>
                                    <asp:ListItem Text="Plumber"></asp:ListItem>
                                </asp:DropDownList>
                </div>

                <div class="col-sm-6 form-group">
                    <label>Experience</label>
                  
                   
                     <asp:TextBox ID="txtExperience" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="col-sm-12 form-group">
                    <label>Adhar No</label>
                    <asp:TextBox ID="txtadhar" runat="server" CssClass="form-control"></asp:TextBox>
                    
                </div>

            </div>

            <!-- Signature -->
            <div class="form-group">
                <label>Upload Biodata</label>
               
                 <asp:FileUpload ID="DocFileUpload" runat="server" />
            </div>

            <hr />

            <div class="text-center">             
                <asp:Button ID="BtnSubmit" runat="server" Text="Registration" cssClass="btn btn-success btn-register" OnClick="BtnSubmit_Click"  />         
            </div>

            <div class="login-link">
                Already have an account?
               
                <a href="LoginPage.aspx">Login here</a>

            </div>

        </div>

    </div>

    </form>
   
</body>
</html>
