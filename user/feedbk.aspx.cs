using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using stream_analysis.DB;


namespace stream_analysis.user
{
	public partial class WebForm40 : System.Web.UI.Page
	{
		db_connection cn = new db_connection();
        //string ab;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txt_date.Text = DateTime.Now.ToString("MM-dd-yyyy");
                txt_time.Text = DateTime.Now.ToString("HH:mm"); // 24-hour format
                                                                // Or use "hh:mm tt" for 12-hour format with AM/PM
            }


            //RangeValidator1.MinimumValue = DateTime.Today.ToShortDateString();
            //RangeValidator1.MaximumValue = "06-14-2025";


            txt_email.Text = Session["uname"].ToString();
            //if (!IsPostBack)
            //{
            //    cn.cmd = new SqlCommand("select * from registration inner join feedback on registration.email_address=feedback.email", cn.connect());
            //    cn.cmd.Parameters.AddWithValue("@email", ab);
            //    cn.dr = cn.cmd.ExecuteReader();
            //    if (cn.dr.Read())
            //    {

            //        txt_name.Text = cn.dr.GetString(4);
            //        txt_email.Text = cn.dr.GetString(2);
            //        txt_date.Text = cn.dr.GetString(10);
            //        txt_time.Text = cn.dr.GetString(9);
            //        txt_cmmnt.Text = cn.dr.GetString(13);
            //    }
        }


        protected void btn_sub_Click(object sender, EventArgs e)
        {
            et_feedback a = new et_feedback();
            a.name = txt_name.Text;
            a.email = txt_email.Text;
            a.date = txt_date.Text;
            a.time = txt_time.Text;
            a.comment = txt_cmmnt.Text;
            op_feedback op = new op_feedback();
            op.feedback_insert(a);
            Response.Write("<script>alert('clicked');</script>");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            txt_name.Text = "";
            txt_email.Text = "";
            txt_date.Text = "";
            txt_time.Text = "";
            txt_cmmnt.Text = "";
        }
    }
}