using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using stream_analysis.DB;
using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using System.Data.SqlClient;
using System.Data;


namespace stream_analysis.user
{
	public partial class WebForm5 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        op_stream opl = new op_stream();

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

            cn.cmd = new SqlCommand("select * from stream ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Guide");
            dt.Columns.Add("College");
            dt.Columns.Add("Career List");
            dt.Columns.Add("Stream Name");


            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cont;
                row["Guide"] = cn.dr["guide"];
                row["College"] = cn.dr["college"];
                row["Career List"] = cn.dr["career_list"];
                row["Stream Name"] = cn.dr["s_ame"];



                dt.Rows.Add(row);
                cont++;
            }
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }
}