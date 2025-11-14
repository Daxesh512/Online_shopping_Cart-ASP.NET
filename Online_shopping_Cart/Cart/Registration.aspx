<%@ Page Title="Registration" Language="C#" MasterPageFile="~/Cart/Usermaster.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Online_shopping_Cart.Cart.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


 <center>
        <table style="width: 448px; height: 440px; background-color: #FF9933; font-size: large; font-weight: bold;">
            <th colspan="2" align="center"><img src="images/snup2.png" id="" width="100px" style="height: 40px"/> </th>
            <tr>
                <td align="center">User ID</td>
                <td align="center"><asp:Label ID="lbl_user_id" runat="server" Text="ID"></asp:Label>
                
                </td>
            </tr>

            <tr>
                <td align="center">Name</td>
                <td align="center"><asp:TextBox ID="txt_cart_name" runat="server" placeholder="Enter Name"></asp:TextBox>
                    
                </td>
            </tr>

            <tr>
                <td align="center">Mobile</td>
                <td align="center"><asp:TextBox ID="txt_cart_mobile" runat="server" placeholder="Enter Mobile No"></asp:TextBox>
                    
                </td>
            </tr>

            <tr>
                <td align="center">Email</td>
                <td align="center"><asp:TextBox ID="txt_cart_email" runat="server" placeholder="Enter Email Id"></asp:TextBox>
                   
                </td>
            </tr>

            <tr>
                <td align="center">Password</td>
                <td align="center"><asp:TextBox ID="txt_cart_pass" runat="server" placeholder=" Enter Password"></asp:TextBox>
                   
                </td>
            </tr>

            <tr>
                <td align="center">Confirm Password</td>
                <td align="center"><asp:TextBox ID="txt_Confirm_cart_pass" runat="server" placeholder="Cofirm Password"></asp:TextBox>
                   
                </td>
            </tr>

            <tr>
                <td colspan="2" align="center"><asp:Button ID="btn_submit_cart" runat="server" Text="Submit" BackColor="#669900" Font-Bold="True" Font-Size="Large" ForeColor="White"  ></asp:Button>
                    &nbsp&nbsp&nbsp<asp:LinkButton ID="LinkButton_cart_login" runat="server" Font-Bold="True" Font-Underline="True" >Login</asp:LinkButton>
                </td>
            </tr>
        </table>
    </center>

</asp:Content>
