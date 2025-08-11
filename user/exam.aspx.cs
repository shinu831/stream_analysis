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
	public partial class WebForm36 : System.Web.UI.Page
	{
		db_connection cn = new db_connection();
		protected void Page_Load(object sender, EventArgs e)
		{
			grid_data();
		}
		void grid_data()
		{
            cn.cmd = new SqlCommand("select * from question ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Question");
            dt.Columns.Add("Option 1");
            dt.Columns.Add("Option 2");
            dt.Columns.Add("Option 3");
            dt.Columns.Add("Option 4");
            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
               // row["#"] = cn.dr["q_id"];
                row["#"] = cont;
                row["Question"] = cn.dr["question"];
                row["Option 1"] = cn.dr["option1"];
                row["Option 2"] = cn.dr["option2"];
                row["Option 3"] = cn.dr["option3"];
                row["Option 4"] = cn.dr["option4"];
                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();

        }
    }
}