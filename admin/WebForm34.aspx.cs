using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_streamanalysis.operation;
using System.Data.SqlClient;
using System.Data;
using stream_analysis.DB;

namespace stream_analysis.admin
{
    public partial class WebForm34 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_science opl = new op_science();

        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();

        }
        void grid_data()
        {
            cn.da = new SqlDataAdapter("select * from science", cn.connect());
            DataTable dt = new DataTable();
            cn.da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();


        }
    }
}