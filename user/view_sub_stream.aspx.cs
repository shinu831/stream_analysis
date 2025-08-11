using BLL_streamanalysis.operation;
using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.user
{
	public partial class WebForm31 : System.Web.UI.Page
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
            cn.cmd = new SqlCommand("select * from sub_stream where strm_name=@strm_name", cn.connect());
            cn.cmd.Parameters.AddWithValue("@strm_name", ab);

            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Main Stream Name");
            dt.Columns.Add("Sub Stream Name");
            dt.Columns.Add("Description");
            dt.Columns.Add("Image");


            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cn.dr["sub_strm_id"];
                row["Main Stream Name"] = cn.dr["strm_name"];
                row["Sub Stream Name"] = cn.dr["sub_strm_name"];
                row["Description"] = LimitedChar(cn.dr["description"].ToString());
                row["Image"] = cn.dr["file_upload"];


                dt.Rows.Add(row);
                cont++;
            }
           Repeater1.DataSource = dt;
           Repeater1.DataBind();
        }
        private string LimitedChar(string s)
        {
            string Limitedwords = string.Empty;
            string[] words = s.Split();
            int wordCount = words.Length;
            if (wordCount > 20)
            {
                return Limitedwords = string.Join(" ", words.Take(10)) + "....";
            }
            else
            {
                return Limitedwords = s;
            }
        }

    }
}
