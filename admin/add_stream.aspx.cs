using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DAL_streamanalysis.entities;
using BLL_streamanalysis.operation;
using System.Data.SqlClient;

namespace stream_analysis.admin
{
	public partial class WebForm4 : System.Web.UI.Page
	{

        protected void Page_Load(object sender, EventArgs e)
		{


		}
		protected void Button1_Click(object sender, EventArgs e)
		{
            
                et_stream a = new et_stream();
            a.guide = txt_guide.Text;
            a.college = txt_College_name.Text;
            a.career_list = drop.SelectedItem.Text;
            a.s_ame = txt_ame.Text;
            op_stream op = new op_stream();
            op.stream_insert(a);
            Response.Write("<script>alert('clicked');</script>");

             
        }
        protected void Button2_Click(object sender, EventArgs e)
        {

             //txt_guide.Text="";
             //txt_College_name.Text = "";
             //drop.SelectedItem.Text="";
             //txt_ame.Text = "";

        }
    }
}