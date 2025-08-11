using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace stream_analysis.admin
{
	public partial class WebForm31 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (!IsPostBack)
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
                op.commerce_insert(a);
                Response.Write("<script>alert('clicked');</script>");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
             file_attachment.FileName.ToString();
            txt_strm.Text="";
             txt_duration.Text="";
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