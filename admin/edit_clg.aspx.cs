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
	public partial class WebForm52 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        int ab=0;

        protected void Page_Load(object sender, EventArgs e)
		{

            ab = Convert.ToInt32(Request.QueryString["clg_id"]);
            if (!IsPostBack)
            {

                cn.cmd = new SqlCommand("select * from clg where clg_id=@clg_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@clg_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    //txt_sub_strm_id = cn.dr.GetString(1);
                    txt_name.Text = cn.dr.GetString(1);
                    txt_address.Text = cn.dr.GetString(2);
                    txt_num.Text = cn.dr.GetString(3);
                    txt_mail.Text = cn.dr.GetString(4);


                }
            }
        }

        //protected void btn_sub_Click(object sender, EventArgs e)
        //{
        //    et_clg el = new et_clg();
        //    //el.sub_strm_id = txt_id.Text;
        //    el.clg_name = txt_num.Text;
        //    el.clg_address = txt_address.Text;
        //    el.phone_num = txt_num.Text;
        //    el.email = txt_mail.Text;

        //    op_clg op = new op_clg();
        //    op.clg_update(el, ab);
        //    Response.Redirect("view_clg.aspx");
        //}

        protected void Button2_Click(object sender, EventArgs e)
        {
            et_clg el = new et_clg();
            //el.sub_strm_id = txt_id.Text;
            el.clg_name = txt_name.Text;
            el.clg_address = txt_address.Text;
            el.phone_num = txt_num.Text;
            el.email = txt_mail.Text;

            op_clg op = new op_clg();
            op.clg_update(el, ab);
            Response.Redirect("view_clg.aspx");
        }
    }
}
