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

	public partial class WebForm33 : System.Web.UI.Page
	{
		db_connection cn = new db_connection();
		protected void Page_Load(object sender, EventArgs e)
		{
			grid_data();
		}
		void grid_data()
		{
            cn.cmd = new SqlCommand("select * from guides ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Guide Name");
            dt.Columns.Add("Qualification");
            dt.Columns.Add("Phone Number");
            dt.Columns.Add("Email");
            dt.Columns.Add("Main Stream Id");




            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["guide_id"];
                row["Guide Name"] = cn.dr["guide_name"];
                row["Qualification"] = cn.dr["qualification"];
                row["Phone Number"] = cn.dr["phone_number"];
                row["Email"] = cn.dr["email"];
                row["Main Stream Id"] = cn.dr["main_strm_id"];



                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

    }
}
