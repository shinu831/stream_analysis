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
	public partial class WebForm12 : System.Web.UI.Page
	{
		db_connection cn = new db_connection();
		int ab = 0;
		protected void Page_Load(object sender, EventArgs e)
		{
			ab = Convert.ToInt32(Request.QueryString[0]);
			if(!IsPostBack)
			{
				cn.cmd = new SqlCommand("select * from stream where s_id=@s_id", cn.connect());
				cn.cmd.Parameters.AddWithValue("@s_id", ab);
				cn.dr = cn.cmd.ExecuteReader();
				if(cn.dr.Read())
				{
                    txt_guide.Text = cn.dr.GetString(1);
                    txt_user.Text = cn.dr.GetValue(2).ToString();
                    txt_College_name.Text = cn.dr.GetString(3);
                    drop.SelectedValue = cn.dr.GetString(4);
					txt_name.Text = cn.dr.GetString(5);



                }
			}
		}

        

        protected void Button1_Click(object sender, EventArgs e)
        {
            et_stream el = new et_stream();
            el.guide = txt_guide.Text;
            el.u_id = Convert.ToInt32(txt_user.Text);
            el.college = txt_College_name.Text;
            el.career_list = drop.SelectedItem.Text;
            el.s_ame = txt_name.Text;
            op_stream op = new op_stream();
            op.stream_update(el, ab);
            Response.Redirect("view_stream.aspx?a=1");
        }
    }
}