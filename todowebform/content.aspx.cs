using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace todowebform
{
    public partial class content : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=DESKTOP-25HCAT1;Initial Catalog=Todoinform;Integrated Security=True");
        SqlCommand cmd;
        //SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            
            con.Open();
            TextBox1.Focus();
            DateTime CurrentDate = DateTime.Now;
            DateTime FutureDate = CurrentDate.AddDays(10);
            TextBox3.Text = FutureDate.ToString("dd-MM-yy");
            TextBox7.Text = CurrentDate.ToString("dd-MM-yy");

          
          
          
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            /*This creates a connection to the SQL Server database named Todoinform using Windows authentication.*/
            string s = "INSERT INTO information VALUES("+ TextBox1.Text + ",'"+ TextBox2.Text + "','"+ TextBox3.Text + "','"+ TextBox4.Text + "','"+ DropDownList1.Text + "','"+ TextBox7.Text + "','"+ TextBox5.Text + "',"+ TextBox6.Text + ",'"+0+"','"+0+"',"+0+")";

            //string s = "insert into information values("+TextBox1.Text+",'"+TextBox2.Text+"',"+TextBox3.Text+",'"+TextBox4.Text+"','"+DropDownList1.Text+"','"+Label9.Text+"','"+TextBox5.Text+"',"+TextBox6.Text+",)";
            cmd = new SqlCommand(s, con);/*SqlCommand executes the SQL query*/
            cmd.ExecuteNonQuery();/*ExecuteNonQuery() inserts the data into the database*/
            TextBox1.Text = TextBox2.Text = TextBox3.Text = TextBox4.Text = TextBox5.Text = TextBox6.Text = string.Empty;/*This clears all input fields after successful insertion*/
            Response.Write("<script>alert('Data Added')</script>");
            Response.Redirect("search_update.aspx");/*Redirects to another page after insertion*/
        }

       
    }
}