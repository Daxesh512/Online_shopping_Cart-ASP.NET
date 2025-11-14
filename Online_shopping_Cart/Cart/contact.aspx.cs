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
    public partial class WebForm5 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_contact_submit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\asp.net\Online_shopping_Cart\Online_shopping_Cart\App_Data\Onlinecart.mdf;Integrated Security=True");
            SqlCommand cmd;

            con.Open();
            try
            {
                string str = "insert into FeedbackTB values('"+txt_contactfullname.Text+"','"+txt_contact_email.Text+"','"+txt_contact_phone.Text+"','"+txt_contatc_message.Text+"')";
                cmd = new SqlCommand(str, con);
                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('your feedback send successfully')</script>");
            }
            catch(Exception ex)
            {
                Response.Write(ex.ToString());
            }
            con.Close();

        }
    }
}