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
    public partial class Search : System.Web.UI.Page
    {
       /* This creates a connection to the SQL Server database named Todoinform using Windows authentication.*/
        SqlConnection con = new SqlConnection(@"Data Source=DESKTOP-25HCAT1;Initial Catalog=Todoinform;Integrated Security=True");
        SqlCommand cmd;
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con.Open();
            string s = "select * from information";
            SqlDataAdapter da = new SqlDataAdapter(s, con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            TextBox1.Focus();

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            //string s = "SELECT * FROM information WHERE Task_id=" + Convert.ToInt32(TextBox1.Text);
            string s = "Select * from information where Task_id=" + TextBox1.Text;
            da = new SqlDataAdapter(s, con);
            DataSet ds = new DataSet();
            datacon dc = new datacon();
            ds = dc.GetData(s);/*ds is a dataset*/
            if (ds.Tables[0].Rows.Count == 0)
                Response.Write("<script>alert('No record  found')</script>");
   
            else
            {
                /*
                 ds= ek DataSet hai
                 Tables[0]= DataSet ke andar first table
                 Rows[0]= Table ki first row
                  Rows[0][0]=  first column 
                 */

                TextBox2.Text = ds.Tables[0].Rows[0][0].ToString();
                TextBox3.Text = ds.Tables[0].Rows[0][1].ToString();
                TextBox4.Text = ds.Tables[0].Rows[0][2].ToString();
                TextBox5.Text = ds.Tables[0].Rows[0][3].ToString();
                TextBox6.Text = ds.Tables[0].Rows[0][4].ToString();
                TextBox7.Text = ds.Tables[0].Rows[0][5].ToString();
                TextBox8.Text = ds.Tables[0].Rows[0][6].ToString();
                TextBox9.Text = ds.Tables[0].Rows[0][7].ToString();
                TextBox10.Text = ds.Tables[0].Rows[0][8].ToString();
                TextBox11.Text = ds.Tables[0].Rows[0][9].ToString();
                TextBox12.Text = ds.Tables[0].Rows[0][10].ToString();
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            string s = "UPDATE information set Task_id=" + TextBox2.Text + ",Task_description='" + TextBox3.Text + "',Task_due_date='" + TextBox4.Text + "',Task_status='" + TextBox5.Text + "',Task_priority='" + TextBox6.Text + "',Creation_date='" + TextBox7.Text + "',Creator_name='" + TextBox8.Text + "',Creator_id=" + TextBox9.Text + ",Last_update_date='" + TextBox10.Text + "',Last_editor_name='" + TextBox11.Text + "',Last_editor_id=" + TextBox12.Text + " WHERE Task_id=" + TextBox1.Text;
            datacon dc = new datacon();
            dc.SetData(s);
            Response.Write("<script>alert('Data Updated')</script>");
            TextBox1.Text = TextBox2.Text = TextBox3.Text = TextBox4.Text = TextBox5.Text = TextBox6.Text = TextBox7.Text = TextBox8.Text = TextBox9.Text = TextBox10.Text = TextBox11.Text = TextBox12.Text = string.Empty;
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            string s= "delete from information where Task_id="+TextBox1.Text+"";
            cmd= new SqlCommand(s, con);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Data Delete')</script>");

        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            Response.Redirect("content.aspx");
        }

        }
    }
