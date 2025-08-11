using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using stream_analysis.DB;
using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using System.Data.SqlClient;
using System.Data;


namespace stream_analysis.admin
{
    public partial class WebForm49 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_sub_stream opl = new op_sub_stream();
        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();
        }
       
            void grid_data()
            {
                cn.cmd = new SqlCommand("select * from sub_stream ", cn.connect());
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
                GridView1.DataSource = dt;
                GridView1.DataBind();

            }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
             
            int i = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "del")
            {
                opl.delete_sub_stream(Convert.ToInt32(GridView1.Rows[i].Cells[3].Text));
                grid_data();
            }
            if (e.CommandName == "upd")
            {
                Response.Redirect("edit_sub_stream.aspx?a=" + GridView1.Rows[i].Cells[3].Text);
            }
        }
    }
    }
    
