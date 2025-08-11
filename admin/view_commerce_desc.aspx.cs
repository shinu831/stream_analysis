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
    public partial class WebForm32 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_commerce opl = new op_commerce();

        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();

        }
        void grid_data()
        {
            cn.da = new SqlDataAdapter("select * from commerce", cn.connect());
            DataTable dt = new DataTable();
            cn.da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int i = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "del")
            {
                opl.delete_commerce(Convert.ToInt32(GridView1.Rows[i].Cells[2].Text));
                grid_data();
            }
            if (e.CommandName == "upd")
            {
                Response.Redirect("edit_commerce.aspx?a=" + GridView1.Rows[i].Cells[2].Text);
            }
        }
    }
}