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
using DAL_streamanalysis.entities;

namespace stream_analysis.admin
{
	public partial class WebForm25 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        op_result opl = new op_result();

        protected void Page_Load(object sender, EventArgs e)
		{
            grid_data();

        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from result", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView2.DataSource = dt;
            //GridView2.DataBind();

            cn.cmd = new SqlCommand("select * from result inner join registration on result.uname=registration.unq_id", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Uname");
            dt.Columns.Add("Category");
            dt.Columns.Add("Total Mark");
            dt.Columns.Add("Test Mark");
            dt.Columns.Add("Date");
            dt.Columns.Add("Potential");
            dt.Columns.Add("Status");
            //dt.Columns.Add("Stream");

            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["rslt_id"];
                row["Uname"] = cn.dr["usname"];
                row["Category"] = cn.dr["category"];
                row["Total Mark"] = cn.dr["total_mark"];
                row["Test Mark"] = cn.dr["test_mark"];
                row["Date"] = cn.dr["date"];
                int ttl = Convert.ToInt32(cn.dr["total_mark"]);
                int mrk = Convert.ToInt32(cn.dr["test_mark"]);

                double percentage = (double)mrk / ttl * 100;

                row["Potential"] = percentage.ToString("F2") + "%";
                //row["Stream"] = cn.dr["stream"];
                if (percentage > 60)
                {
                    row["Status"] = "1";
                }
               
                else
                {
                    row["Status"] = "0";
                }


                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

      
    }
}