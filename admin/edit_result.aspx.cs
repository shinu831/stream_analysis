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
	public partial class WebForm29 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        int ab = 0;

        protected void Page_Load(object sender, EventArgs e)
		{
            ab = Convert.ToInt32(Request.QueryString[0]);
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from result where rslt_id=@rslt_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@rslt_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    txt_uname.Text = cn.dr.GetString(1);
                    txt_uid.Text = cn.dr.GetString(2);
                    txt_cat.Text = cn.dr.GetString(3);
                    txt_total_mark.Text = cn.dr.GetString(4);
                    txt_test_mark.Text = cn.dr.GetString(5);
                    txt_date.Text = cn.dr.GetString(6);
                    txt_time.Text = cn.dr.GetString(7);
                    txt_stream.Text = cn.dr.GetString(8);


                }
            }
        }



        protected void btn_submit_Click(object sender, EventArgs e)
        {
            et_result el = new et_result();
            el.uname = txt_uname.Text;
            el.u_id = txt_uid.Text;
            el.category =txt_cat.Text;
            el.total_mark = txt_total_mark.Text;
            el.test_mark = txt_test_mark.Text;
            el.date = txt_date.Text;
            el.time = txt_time.Text;
            el.stream = txt_stream.Text;
            op_result op = new op_result();
            op.result_update(el, ab);
            Response.Redirect("view_results.aspx");
        }
    }
}
	
