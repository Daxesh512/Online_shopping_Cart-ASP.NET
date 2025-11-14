using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Online_shopping_Cart.Cart
{
    public partial class WebForm9 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\asp.net\Online_shopping_Cart\Online_shopping_Cart\App_Data\Onlinecart.mdf;Integrated Security=True");
        SqlCommand cmd;
        SqlDataAdapter da = new SqlDataAdapter();
        DataSet ds = new DataSet();
        DataTable dt = new DataTable();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void LinkButton1_cart_Click(object sender, EventArgs e)
        {
            Response.Redirect("Registration.aspx");
        }

        protected void btn_cart_login_Click(object sender, EventArgs e)
        {
            con.Open();
            try
            {
                if(DropDownList_cart_signin.SelectedValue.ToString()=="User")
                {
                    string str = "select * from UserTB where Email='" + txt_cart_username.Text + "' and Pass='" + txt_cart_password.Text + "'";
                    da = new SqlDataAdapter(str, con);
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        Response.Redirect("shope.aspx");
                    }
                    else
                    {
                        Response.Redirect("shope.aspx");
                    }
                }
                else if(DropDownList_cart_signin.SelectedValue.ToString()=="Admin")
                {
                    string str = "select * from UserTB where Email='" + txt_cart_username.Text + "' and Pass='" + txt_cart_password.Text + "'";
                    da = new SqlDataAdapter(str, con);
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        Response.Redirect("MainShope.aspx");
                    }
                    else
                    {
                        Response.Redirect("MainShope.aspx");
                    }
                }
               
            }
            catch(Exception ex)
            {
               
            }
            finally
            {
                con.Close();
            }
        }
    }
}