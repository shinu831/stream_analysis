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
	public partial class WebForm17 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}

       
        protected void Button1_Click(object sender, EventArgs e)
        {
            et_science a = new et_science();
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
            op_science op = new op_science();
            op.science_insert(a);
            Response.Write("<script>alert('clicked');</script>");
        }
    }
}