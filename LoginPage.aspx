<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="selfregistration.LoginPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title></title>
    <meta name="viewport"
        content="width=device-width, initial-scale=1.0" />
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <link href="Content/login.css" rel="stylesheet" />

    <script src="Scripts/jquery-3.7.1.min.js"></script>
    <script src="Scripts/bootstrap.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">

        <div class="hero-text">
            <h1>সেবা সেতু  </h1>
            <h2>আপনার এলাকার দক্ষ মানুষের পরিষেবা এখন এক জায়গায়</h2>
            <!--<p>
            আপনার েয়াজনীয় সব পিরেষবা খু ঁেজ িনন সহেজ ত এবং িনভরেযাগ ভােব
        </p>-->

        </div>
        <div class="login-wrapper">

            <div class="login-box">

                <div class="avatar">
                    <span class="glyphicon glyphicon-user"></span>
                </div>


                <div class="login-content">

                    <h3>Member Login</h3>

                    <div class="form-group">

                        <asp:TextBox ID="txtusername" runat="server" CssClass="form-control"
                            placeholder="Username" class="glyphicon glyphicon-user"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <asp:TextBox ID="txtpassword" runat="server" CssClass="form-control"
                            TextMode="Password"
                            placeholder="Password" Class="glyphicon glyphicon-lock"></asp:TextBox>
                    </div>
                    <!-- Buttons Left and Right -->
                    <div class="login-buttons">
                        <asp:Button ID="BtnGuest" runat="server" Text="Guest" class="btn btn-login" OnClick="BtnGuest_Click" />
                        <asp:Button ID="BtnRegisttation" runat="server" Text="Registtration" class="btn btn-login" OnClick="BtnRegisttation_Click" />
                    </div>

                    <!--<asp:Label ID="lblmsg"
                           runat="server">
                </asp:Label>-->

                </div>

                <div class="login-footer">
                    <a href="#">Forgot Password?</a>
                </div>

            </div>

        </div>

    </form>

</body>
</html>
