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
	public partial class WebForm14 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        op_registration opl = new op_registration();

        protected void Page_Load(object sender, EventArgs e)
		{
            grid_data();
        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from registration", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from registration ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("UserName");
            dt.Columns.Add("Email Address");
            dt.Columns.Add("Gender");
           
            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cont;
                row["UserName"] = cn.dr["uname"];
                row["Email Address"] = cn.dr["email_address"];
                row["Gender"] = cn.dr["gender"];
               

                dt.Rows.Add(row);
                cont++;
            }
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
	}
}