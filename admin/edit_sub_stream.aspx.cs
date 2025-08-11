using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.admin
{
	public partial class WebForm50 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        //string i;
        int ab = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            //i = Request.QueryString[0];
            //ab = Convert.ToInt32(i);
            ab = Convert.ToInt32(Request.QueryString[0]);
            if (!IsPostBack)
            {

                cn.cmd = new SqlCommand("select * from sub_stream where sub_strm_id=@sub_strm_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@sub_strm_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    //txt_sub_strm_id = cn.dr.GetString(1);
                    txt_main.Text = cn.dr.GetString(1);
                    txt_sub.Text = cn.dr.GetString(2);
                    txt_desc.Text = cn.dr.GetString(3);


                }
            }
        }

        protected void btn_sub_Click(object sender, EventArgs e)
        {
            et_sub_stream el = new et_sub_stream();
            //el.sub_strm_id = txt_id.Text;
            el.strm_name = txt_main.Text;
            el.sub_strm_name = txt_sub.Text;
            el.description = txt_desc.Text;

            op_sub_stream op = new op_sub_stream();
            op.sub_stream_update(el, ab);
            Response.Redirect("view_sub_stream.aspx");
        }
    }
}