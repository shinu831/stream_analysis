using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using stream_analysis.DB;

namespace stream_analysis.user
{
	public partial class WebForm41 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        string ab;
        protected void Page_Load(object sender, EventArgs e)
		{
            ab = Request.QueryString[0];
            grid_data();

        }
        void grid_data()
        {
            cn.cmd = new SqlCommand("select * from sub_stream where strm_name=@strm_name", cn.connect());
            cn.cmd.Parameters.AddWithValue("@strm_name", ab);

            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Main Stream Name");
            dt.Columns.Add("Sub Stream Name");
            dt.Columns.Add("Description");



            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["sub_strm_id"];
                row["Main Stream Name"] = cn.dr["strm_name"];
                row["Sub Stream Name"] = cn.dr["sub_strm_name"];
                row["Description"] = cn.dr["description"];



                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
    }
}