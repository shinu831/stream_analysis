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
	public partial class WebForm13 : System.Web.UI.Page
	{
		db_connection cn = new db_connection();
		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void Button1_Click(object sender, EventArgs e)
        {

            string upload = Request.PhysicalApplicationPath + "mainstr\\";
            string tname = txt_main.Text.Substring(0, 3);
            string BTINMG;


            BTINMG = tname + ".jpg";


            if (file_attachment.HasFile)
            {
                file_attachment.SaveAs(upload + BTINMG);
            }

            cn.cmd = new SqlCommand("insert into main_stream values(@strm_name,@description,@file_upload,@clg_id)", cn.connect());
            cn.cmd.Parameters.AddWithValue("@strm_name", txt_main.Text);
            cn.cmd.Parameters.AddWithValue("@description", txt_desc.Text);
            cn.cmd.Parameters.AddWithValue("@file_upload", BTINMG);
            cn.cmd.Parameters.AddWithValue("@clg_id", txt_clg_id.Text);
            cn.cmd.ExecuteNonQuery();

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            txt_main.Text = " ";
            txt_desc.Text = " ";
            txt_clg_id.Text = " ";
        }
    }
}