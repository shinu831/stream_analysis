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
	public partial class WebForm10 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        int ab = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            ab = Convert.ToInt32(Request.QueryString[0]);
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from main_stream1 where strm_id=@strm_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@strm_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    txt_main.Text = cn.dr.GetString(1);
                    txt_sub.Text = cn.dr.GetString(2);
                    txt_clg.Text = cn.dr.GetString(3);
                    txt_start_date.Text = cn.dr.GetString(4);



                }
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {

            //et_main_stream a = new et_main_stream();
            //a.main_stream = txt_main.Text;
            //a.sub_stream = txt_sub.Text;
            //a.college = txt_clg.Text;
            //a.start_date = txt_start_date.Text;
            //op_main_stream1 op = new op_main_stream1();
            //op.main_stream1_update(a,ab);
            //Response.Redirect("view_main_stream1.aspx");
        }


        protected void Button1_Click1(object sender, EventArgs e)
        {

        }
    }
}