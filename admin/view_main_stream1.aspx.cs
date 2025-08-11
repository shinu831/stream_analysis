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
    public partial class WebForm11 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_main_stream1 opl = new op_main_stream1();

        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();

        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from main_stream1", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from main_stream1 ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Main Stream");
            dt.Columns.Add("Sub Stream");
            dt.Columns.Add("College");
            dt.Columns.Add("Start Date");
            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["strm_id"]; 
                row["Main Stream"] = cn.dr["main_stream"];
                row["Sub Stream"] = cn.dr["sub_stream"];
                row["College"] = cn.dr["college"];
                row["Start Date"] = cn.dr["start_date"];
               
                dt.Rows.Add(row);
                cont++;
            }
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            //int i = Convert.ToInt32(e.CommandArgument);
            //if (e.CommandName == "del")
            //{
            //    opl.delete_main_stream1(Convert.ToInt32(GridView1.Rows[i].Cells[2].Text));
            //    grid_data();
            //}
            //if (e.CommandName == "upd")
            //{
            //    Response.Redirect("edit_main_stream1.aspx?a=" + GridView1.Rows[i].Cells[2].Text);
            }
        }
    }
