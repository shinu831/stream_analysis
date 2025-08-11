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
	public partial class WebForm1 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        op_guides opl = new op_guides();
        protected void Page_Load(object sender, EventArgs e)
		{
            grid_data();
        }
        void grid_data()
        {
            //cn.da = new SqlDataAdapter("select * from guide", cn.connect());
            //DataTable dt = new DataTable();
            //cn.da.Fill(dt);
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

            cn.cmd = new SqlCommand("select * from guide ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Guide Name");
            dt.Columns.Add("Mobile Number");
            dt.Columns.Add("College");
            dt.Columns.Add("Stream");
            dt.Columns.Add("Email");
            dt.Columns.Add("Address");
            dt.Columns.Add("Joining Date");

            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["g_id"]; 
                row["Guide Name"] = cn.dr["g_name"];
                row["Mobile Number"] = cn.dr["mobile"];
                row["College"] = cn.dr["college"];
                row["stream"] = cn.dr["stream"];
                row["Email"] = cn.dr["email"];
                row["Address"] = cn.dr["address"];
                row["Joining Date"] = cn.dr["joining_date"];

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
            //    opl.delete_guide(Convert.ToInt32(GridView1.Rows[i].Cells[2].Text));
            //    grid_data();
            //}
            //if (e.CommandName == "upd")
            //{
            //    Response.Redirect("edit_guide.aspx?a=" + GridView1.Rows[i].Cells[2].Text);
            //}


        }
    }
}