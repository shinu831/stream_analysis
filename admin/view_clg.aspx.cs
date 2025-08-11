using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_streamanalysis.operation;

namespace stream_analysis.admin
{
    public partial class WebForm46 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_clg opl = new op_clg();

        protected void Page_Load(object sender, EventArgs e)
        {
            grid_data();
        }
        void grid_data()
        {
            cn.cmd = new SqlCommand("select * from clg ", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("clg_id");
            dt.Columns.Add("College Name");
            dt.Columns.Add("Colllege Address");
            dt.Columns.Add("Phone Number");
            dt.Columns.Add("Email");
            dt.Columns.Add("File Upload");


            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["clg_id"] = cn.dr["clg_id"];
                row["College Name"] = cn.dr["clg_name"];
                row["Colllege Address"] = cn.dr["clg_address"];
                row["Phone Number"] = cn.dr["phone_num"];
                row["Email"] = cn.dr["email"];
                row["File Upload"] = cn.dr["file_upload"];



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
                opl.delete_clg(Convert.ToInt32(GridView1.Rows[i].Cells[2].Text));
                grid_data();
            }
            if (e.CommandName == "upd")
            {
                Response.Redirect("edit_clg.aspx?a=" + GridView1.Rows[i].Cells[1].Text);
            }

        }
    }
}

