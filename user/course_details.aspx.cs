using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using stream_analysis.DB;

namespace stream_analysis.user
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        string ab;
        protected void Page_Load(object sender, EventArgs e)
        {
            ab = Request.QueryString[0];
            grid_data();


        }
        void grid_data()
        {
            cn.cmd = new SqlCommand("select description  from sub_stream where sub_strm_name=@sub_strm_name", cn.connect());
            cn.cmd.Parameters.AddWithValue("@sub_strm_name", ab);
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            
            dt.Columns.Add("description");

            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["description"] = cn.dr["description"];
                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
    }
}
