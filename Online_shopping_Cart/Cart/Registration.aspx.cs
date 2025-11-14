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
    public partial class WebForm8 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\asp.net\Online_shopping_Cart\Online_shopping_Cart\App_Data\Onlinecart.mdf;Integrated Security=True");
        SqlCommand cmd;
        SqlDataAdapter da = new SqlDataAdapter();
        DataSet ds = new DataSet();
        int id1 = 1;


        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();

            string str = "select max(Id) as Id from UserTB";
            da = new SqlDataAdapter(str, con);
            da.Fill(ds);

            id1 = 1;

            id1 = int.Parse(ds.Tables[0].Rows[0]["Id"].ToString());

            if(id1 > 0)
            {
                id1++;
            }
            else
            {
                id1 = 1;
            }

            lbl_user_id.Text = id1.ToString();
            con.Close();

        }

        protected void btn_submit_cart_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();
                string str1 = "insert into UserTB values("+lbl_user_id.Text+",'"+txt_cart_name.Text+"','"+txt_cart_mobile.Text+"','"+txt_cart_email.Text+"','"+txt_cart_pass.Text+"')";
                cmd = new SqlCommand(str1, con);
                cmd.ExecuteNonQuery();

                
                Response.Write("<script>alert('Your Registration Successsfully..')</script>");

            }
            catch(Exception ex)
            {
                Response.Write(ex.ToString());

            }
            finally
            {
                con.Close();
            }
        }

        protected void LinkButton_cart_login_Click(object sender, EventArgs e)
        {
            Response.Redirect("SignIn.aspx");
        }
    }
}