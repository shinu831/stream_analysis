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

namespace stream_analysis.user
{
    public partial class WebForm8 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_main_stream1 opl = new op_main_stream1();

        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();


        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from feedback", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from feedback ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Name");
            dt.Columns.Add("Email");
            dt.Columns.Add("Date");
            dt.Columns.Add("Time");
            dt.Columns.Add("Comments");
           
           
            //dt.Columns.Add("Username");


            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["f_id"];
                row["Name"] = cn.dr["name"];
                row["Email"] = cn.dr["email"];
                row["Date"] = cn.dr["date"];
                row["Time"] = cn.dr["time"];
                row["Comments"] = cn.dr["comment"];
               
               
                //row["Username"] = cn.dr["uname"];


                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
    }
}