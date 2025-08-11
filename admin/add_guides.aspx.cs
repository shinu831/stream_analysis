using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Xml.Linq;
using stream_analysis.DB;


namespace stream_analysis.admin
{
	public partial class WebForm45 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void Button3_Click(object sender, EventArgs e)
        {
			cn.cmd=new SqlCommand("insert into guides values (@guide_name,@qualification,@phone_number,@email,@main_strm_id,@clg_id,@strm_name)", cn.connect());
			cn.cmd.Parameters.AddWithValue("@guide_name", txt_name.Text);
            cn.cmd.Parameters.AddWithValue("@qualification", txt_quali.Text);
            cn.cmd.Parameters.AddWithValue("@phone_number", txt_num.Text);
            cn.cmd.Parameters.AddWithValue("@email", txt_mail.Text);
            cn.cmd.Parameters.AddWithValue("@main_strm_id", txt_strm.Text);
            cn.cmd.Parameters.AddWithValue("@clg_id", txt_clg_id.Text);
            cn.cmd.Parameters.AddWithValue("@strm_name", txt_strem.Text);
            cn.cmd.ExecuteNonQuery();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            txt_name.Text = "";
            txt_quali.Text = "";
            txt_num.Text = "";
            txt_mail.Text = "";
            txt_strm.Text = "";
            txt_clg_id.Text = "";
            txt_strem.Text = "";
        }
    }
}