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
	public partial class WebForm6 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        op_science opl = new op_science();

        protected void Page_Load(object sender, EventArgs e)
		{
            grid_data();

        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from science", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from science ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("File Attachment");
            dt.Columns.Add("Main Stream");
            dt.Columns.Add("Duration");
            dt.Columns.Add("Price");
            dt.Columns.Add("Date");
            dt.Columns.Add("Heading");
            dt.Columns.Add("Sub Stream1");
            dt.Columns.Add("Descriptions1");
            dt.Columns.Add("Sub Stream2");
            dt.Columns.Add("Descriptions2");
            dt.Columns.Add("Sub Stream3");
            dt.Columns.Add("Descriptions3");
            dt.Columns.Add("Sub Stream4");
            dt.Columns.Add("Descriptions4");
           

            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["science_id"];
                row["File Attachment"] = cn.dr["file_attachment"];
                row["Main Stream"] = cn.dr["main_stream"];
                row["Duration"] = cn.dr["duration"];
                row["Price"] = cn.dr["price"];
                row["Date"] = cn.dr["date"];
                row["Heading"] = cn.dr["heading"];
                row["Sub Stream1"] = cn.dr["sub_stream1"];
                row["Descriptions1"] = cn.dr["desc1"];
                row["Sub Stream2"] = cn.dr["sub_stream2"];
                row["Descriptions2"] = cn.dr["desc2"];
                row["Sub Stream3"] = cn.dr["sub_stream3"];
                row["Descriptions3"] = cn.dr["desc3"];
                row["Sub Stream4"] = cn.dr["sub_stream4"];
                row["Descriptions4"] = cn.dr["desc4"];
                dt.Rows.Add(row);
                cont++;
            }
            GridView1.DataSource = dt;
            GridView1.DataBind();

        }
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int i = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "del")
            {
                opl.delete_science(Convert.ToInt32(GridView1.Rows[i].Cells[2].Text));
                grid_data();
            }
            if (e.CommandName == "upd")
            {
                Response.Redirect("edit_science.aspx?a=" + GridView1.Rows[i].Cells[2].Text);
            }
        }
    }
}