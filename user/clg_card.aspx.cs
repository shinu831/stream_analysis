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
	public partial class WebForm3 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();

        protected void Page_Load(object sender, EventArgs e)
		{
			grid_data();
		}
		void grid_data()
		{
            cn.cmd = new SqlCommand("select * from clg ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("College Name");
            dt.Columns.Add("College Address");
            dt.Columns.Add("Phone Number");
            dt.Columns.Add("Email");
            dt.Columns.Add("File Upload");



            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["clg_id"];
                row["College Name"] = cn.dr["clg_name"];
                row["College Address"] = cn.dr["clg_address"];
                row["Phone Number"] = cn.dr["phone_num"];
                row["Email"] = cn.dr["email"];
                row["File Upload"] = cn.dr["file_upload"];



                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

    }
}
