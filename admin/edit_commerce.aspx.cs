using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using BLL_streamanalysis.DB_conn;
using DAL_streamanalysis.entities;
using stream_analysis.DB;
using BLL_streamanalysis.operation;
namespace stream_analysis.admin
{
    public partial class WebForm18 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        int ab = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            ab = Convert.ToInt32(Request.QueryString[0]);
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from commerce where comm_id=@comm_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@comm_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    txt_strm.Text = cn.dr.GetString(2);
                    txt_duration.Text = cn.dr.GetString(3);
                    txt_price.Text = cn.dr.GetString(4);
                    txt_date.Text = cn.dr.GetString(5);
                    TextBox1.Text = cn.dr.GetString(6);
                    TextBox2.Text = cn.dr.GetString(7);
                    TextBox3.Text = cn.dr.GetString(8);
                    TextBox4.Text = cn.dr.GetString(9);
                    TextBox5.Text = cn.dr.GetString(10);
                    TextBox6.Text = cn.dr.GetString(11);
                    TextBox7.Text = cn.dr.GetString(12);
                    TextBox8.Text = cn.dr.GetString(13);
                    TextBox9.Text = cn.dr.GetString(14);



                }

            }
        }
        protected void Button2_Click(object sender, EventArgs e)
        {
           
                et_commerce a = new et_commerce();
                a.file_attachment = file_attachment.FileName.ToString();
                a.main_stream = txt_strm.Text;
                a.duration = txt_duration.Text;
                a.price = txt_price.Text;
                a.date = txt_date.Text;
                a.heading = TextBox1.Text;
                a.sub_stream1 = TextBox2.Text;
                a.desc1 = TextBox3.Text;
                a.sub_stream2 = TextBox4.Text;
                a.desc2 = TextBox5.Text;
                a.sub_stream3 = TextBox6.Text;
                a.desc3 = TextBox7.Text;
                a.sub_stream4 = TextBox8.Text;
                a.desc4 = TextBox9.Text;

                op_commerce op = new op_commerce();
                op.commerce_update(a, ab);
                Response.Redirect("view_commerce_desc.aspx?a=2");
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
             //file_attachment.Text="";
            txt_strm.Text="";
             txt_duration.Text = "";
            txt_price.Text = "";
             txt_date.Text = "";
            TextBox1.Text = "";
             TextBox2.Text = "";
            TextBox3.Text = "";
             TextBox4.Text = "";
            TextBox5.Text = "";
             TextBox6.Text = "";
             TextBox7.Text = "";
             TextBox8.Text = "";
             TextBox9.Text = "";

        }
    }
}
