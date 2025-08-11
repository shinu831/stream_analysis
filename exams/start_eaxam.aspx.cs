using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using stream_analysis.DB;
using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;

namespace stream_analysis.exams
{
	public partial class start_eaxam : System.Web.UI.Page
    {
        string ab, category="", stream;
        db_connection cn = new db_connection();
        protected void Page_Load(object sender, EventArgs e)
		{
            category = Request.QueryString[0];

            grid_data();
             ab = Session["uname"].ToString();


        }

        void grid_data()
        {
            cn.cmd = new SqlCommand("select * from question where category='"+category+"'", cn.connect());
            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            dt.Columns.Add("Question");
            dt.Columns.Add("Option 1");
            dt.Columns.Add("Option 2");
            dt.Columns.Add("Option 3");
            dt.Columns.Add("Option 4");
            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                // row["#"] = cn.dr["q_id"];
                row["#"] = cont;
                row["Question"] = cn.dr["question"];
                row["Option 1"] = cn.dr["option1"];
                row["Option 2"] = cn.dr["option2"];
                row["Option 3"] = cn.dr["option3"];
                row["Option 4"] = cn.dr["option4"];
                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();

        }

        protected void btn_result_Click(object sender, EventArgs e)
        {
            Random r = new Random();
            int mrk = r.Next(0,10);
            et_result a = new et_result();
            a.category = category;
            a.test_mark = (mrk * 10).ToString();
            a.total_mark = 100.ToString();
            a.date = DateTime.Today.ToString("dd/mm/yyyy");
            a.time = DateTime.Today.ToString("hh:mm:ss tt");
            a.uname = ab;
            a.stream = category;



            op_result op = new op_result();
            op.result_insert(a);
            Response.Redirect("../user/view_result.aspx");
            Response.Write("<script>alert('clicked');</script>");
        }
    }
}