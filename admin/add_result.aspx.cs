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
	public partial class WebForm5 : System.Web.UI.Page
	{
        
		protected void Page_Load(object sender, EventArgs e)
		{
            //txt_uname.Text = Session["uname"].ToString();

        }

        protected void btn_sub_Click(object sender, EventArgs e)
        {
            //if (!IsPostBack)
            //{

                et_result a = new et_result();
                a.uname = txt_uname.Text;
                a.u_id = txt_uid.Text;
                a.category = txt_cat.Text;
                a.total_mark = txt_total_mark.Text;
                a.test_mark = txt_test_mark.Text;
                a.date = txt_date.Text;
                a.time = txt_time.Text;
                //a.stream = txt_stream.Text;

                op_result op = new op_result();
                op.result_insert(a);
                Response.Write("<script>alert('clicked');</script>");
            //}

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            txt_uname.Text="";
             txt_uid.Text="";
             txt_cat.Text="";
            txt_total_mark.Text="";
            txt_test_mark.Text="";
             txt_date.Text="";
             txt_time.Text="";
        }
    }
}