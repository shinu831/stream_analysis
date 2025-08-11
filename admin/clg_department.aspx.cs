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
    public partial class WebForm44 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        protected void Page_Load(object sender, EventArgs e)
        {
       
        }


        protected void Button3_Click1(object sender, EventArgs e)
        {
            cn.cmd = new SqlCommand("insert into clg_department values(@sub_strm_id)", cn.connect());
            cn.cmd.Parameters.AddWithValue("@sub_strm_id", txt_id.Text);

            cn.cmd.ExecuteNonQuery();

        }
    }
}