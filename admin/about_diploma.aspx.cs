using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DAL_streamanalysis.entities;
using BLL_streamanalysis.operation;
using System.Data.SqlClient;
using stream_analysis.DB;

namespace stream_analysis.admin
{
	public partial class WebForm16 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();

        protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void Button1_Click(object sender, EventArgs e)
        {
            cn.cmd = new SqlCommand("insert into clg values(@clg_name,@clg_address,@phone_number,@email,@file_upload)", cn.connect());
            cn.cmd.Parameters.AddWithValue("@clg_name", txt_name.Text);
            cn.cmd.Parameters.AddWithValue("@clg_address", txt_address.Text);
            cn.cmd.Parameters.AddWithValue("@phone_number", txt_num.Text);
            cn.cmd.Parameters.AddWithValue("@email", txt_mail.Text);
            cn.cmd.Parameters.AddWithValue("@file_upload", file_upload.FileName.ToString());

            cn.cmd.ExecuteNonQuery();

        }
    }
}