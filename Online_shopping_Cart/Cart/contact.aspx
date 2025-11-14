<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Cart/Usermaster.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="Online_shopping_Cart.Cart.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

 <!--//main-content-->
    <!---->
    <ol class="breadcrumb">
        <li class="breadcrumb-item">
            <a href="">Home</a>
        </li>
        <li class="breadcrumb-item active">Contact Us</li>
    </ol>
    <!---->
    <!--// mian-content -->
    <!-- banner -->
    <section class="ab-info-main py-5">
        <div class="container py-3">
            <h3 class="tittle text-center"><span class="sub-tittle">Find Us</span> Contact Us</h3>
            <div class="row contact-main-info mt-5">
                <div class="col-md-6 contact-right-content">
                    <form action="#" method="post">
                       
                        <asp:TextBox ID="txt_contactfullname" placeholder="Full Name" runat="server"></asp:TextBox>
                        <asp:TextBox ID="txt_contact_email" class="email" placeholder="Email ID" runat="server"></asp:TextBox>
                      <asp:TextBox ID="txt_contact_phone" placeholder="phone no" TextMode="Phone" runat="server"></asp:TextBox>
                       <asp:TextBox ID="txt_contatc_message" placeholder="Message" TextMode="MultiLine" runat="server"></asp:TextBox>
                       
                       
                        <div class="read mt-3">
                            <asp:Button ID="btn_contact_submit" runat="server" Text="Send" OnClick="btn_contact_submit_Click" />
                           
                        </div>
                    </form>
                </div>
                <div class="col-md-6 contact-left-content">
                    <div class="address-con">
                        <h4 class="mb-2"><span class="fa fa-phone-square" aria-hidden="true"></span> Phone</h4>
                        <p>+2844 222111</p>
                        
                    </div>
                    <div class="address-con my-4">
                        <h4 class="mb-2"><span class="fa fa-envelope-o" aria-hidden="true"></span> Email </h4>
                        <p><a href="#">shoppingcart@gmail.com</a></p>
                       
                    </div>
                    <div class="address-con mb-4">
                        <h4 class="mb-2"><span class="fa fa-fax" aria-hidden="true"></span> Fax</h4>

                        <p>+02844 222111</p>
                    </div>
                    <div class="address-con">
                        <h4 class="mb-2"><span class="fa fa-map-marker" aria-hidden="true"></span> Location </h4>

                        <p>Mahuva-Bhavanagar High Way, Bhadrod </p>
                    </div>

                </div>

            </div>
          <%--  <div class="map-fo mt-lg-5 mt-4">
                <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d423286.27404345275!2d-118.69191921441556!3d34.02016130939095!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x80c2c75ddc27da13%3A0xe22fdf6f254608f4!2sLos+Angeles%2C+CA%2C+USA!5e0!3m2!1sen!2sin!4v1522474296007" allowfullscreen></iframe>
            </div>--%>
        </div>
    </section>


    <!-- //contact -->


</asp:Content>
