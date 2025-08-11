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
    public partial class WebForm35 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();
        }
        void grid_data()
        {
            {
                cn.cmd = new SqlCommand("select * from clg_department ", cn.connect());
                cn.dr = cn.cmd.ExecuteReader();
                DataTable dt = new DataTable();
                dt.Columns.Add("#");
                dt.Columns.Add("Sub Stream Id");





                int cont = 1;
                while (cn.dr.Read())
                {
                    DataRow row = dt.NewRow();
                    row["#"] = cn.dr["clg_id"];
                    row["Sub Stream Id"] = cn.dr["sub_strm_id"];




                    dt.Rows.Add(row);
                    cont++;
                }
                GridView1.DataSource = dt;
                GridView1.DataBind();

            }
        }
    }
}