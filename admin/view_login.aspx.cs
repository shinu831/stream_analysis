using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using stream_analysis.DB;
using BLL_streamanalysis.operation;
using System.Data.SqlClient;
using System.Data;


namespace stream_analysis.admin
{
	public partial class WebForm8 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        op_login opl = new op_login();

        protected void Page_Load(object sender, EventArgs e)
		{
            grid_data();

        }
        void grid_data()
        {
            cn.da = new SqlDataAdapter("select * from login", cn.connect());
            DataTable dt = new DataTable();
            cn.da.Fill(dt);
            GridView2.DataSource = dt;
            GridView2.DataBind();
        }
    }
}