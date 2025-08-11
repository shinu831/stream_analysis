using BLL_streamanalysis.operation;
using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.user
{
	public partial class WebForm30 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();

        protected void Page_Load(object sender, EventArgs e)
		{
			grid_data();
		}
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from stream", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from main_stream ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Stream Name");
            dt.Columns.Add("Description");
            dt.Columns.Add("Image");
          


            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["main_strm_id"];
                row["Stream Name"] = cn.dr["strm_name"];
                row["Description"] = cn.dr["description"];
                row["Image"] = cn.dr["file_upload"];



                dt.Rows.Add(row);
                cont++;
            }
           Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            Response.Redirect("view_sub_stream.aspx");
        }
        protected void btn_view_Click(object sender, EventArgs e)
        {
            Response.Redirect("../exams/start_eaxam.aspx?a=");

        }
    }
}