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
    public partial class WebForm13 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_main_stream1 opl = new op_main_stream1();

        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();

        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from human", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from commerce ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("File Attachment");
            dt.Columns.Add("Main Stream");
            dt.Columns.Add("Duration");
            dt.Columns.Add("Price");
            dt.Columns.Add("Date");
            dt.Columns.Add("Heading");
            dt.Columns.Add("Sub Stream 1");
            dt.Columns.Add("Description 1");
            dt.Columns.Add("Sub Stream 2");
            dt.Columns.Add("Description 2");
            dt.Columns.Add("Sub Stream 3");
            dt.Columns.Add("Description 3");
            dt.Columns.Add("Sub Stream 4");
            dt.Columns.Add("Description 4");



            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["comm_id"];
                row["File Attachment"] = cn.dr["file_attachment"];
                row["Main Stream"] = cn.dr["main_stream"];
                row["Duration"] = cn.dr["duration"];
                row["Price"] = cn.dr["price"];
                row["Date"] = cn.dr["date"];
                row["Heading"] = cn.dr["heading"];
                row["Sub Stream 1"] = cn.dr["sub_stream1"];
                row["Description 1"] = cn.dr["desc1"];
                row["Sub Stream 2"] = cn.dr["sub_stream2"];
                row["Description 2"] = cn.dr["desc2"];
                row["Sub Stream 3"] = cn.dr["sub_stream3"];
                row["Description 3"] = cn.dr["desc3"];
                row["Sub Stream 4"] = cn.dr["sub_stream4"];
                row["Description 4"] = cn.dr["desc4"];

                dt.Rows.Add(row);
                cont++;
            }
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }
}