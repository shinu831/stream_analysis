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
	public partial class WebForm9 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        int ab = 0;

        protected void Page_Load(object sender, EventArgs e)
		{
            //ab = Convert.ToInt32(Request.QueryString[0]);
            //if (!IsPostBack)
            //{
            //    cn.cmd = new SqlCommand("select * from guide where g_id=@g_id", cn.connect());
            //    cn.cmd.Parameters.AddWithValue("@g_id", ab);
            //    cn.dr = cn.cmd.ExecuteReader();
            //    if (cn.dr.Read())
            //    {
            //        txt_name.Text = cn.dr.GetString(1);
            //        txt_num.Text = cn.dr.GetString(2);
            //        txt_clg.Text = cn.dr.GetString(3);
            //        txt_strm.Text = cn.dr.GetString(4);
            //        txt_mail.Text = cn.dr.GetString(5);
            //        txt_adrs.Text = cn.dr.GetString(6);
            //        txt_date.Text = cn.dr.GetString(7);


            //    }
            }

        
       
        protected void btn_sub_Click(object sender, EventArgs e)
        {
           
                //et_guide el = new et_guide();
                //el.g_name = txt_name.Text;
                //el.mobile = txt_num.Text;
                //el.college = txt_clg.Text;
                //el.stream = txt_strm.Text;
                //el.email = txt_mail.Text;
                //el.address = txt_adrs.Text;
                //el.joining_date = txt_date.Text;
                //op_guides op = new op_guides();
                //op.guide_update(el, ab);
                //Response.Redirect("view_guide.aspx");
            
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
           //  txt_name.Text="";  
           // txt_num.Text = "";
           // txt_clg.Text = "";
           // txt_strm.Text = "";
           //  txt_mail.Text = "";
           //txt_adrs.Text = "";
           //  txt_date.Text = "";

        }
    }
}