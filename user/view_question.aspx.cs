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


namespace stream_analysis.user
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();

        string n;

        protected void Page_Load(object sender, EventArgs e)
        {
            n = Request.QueryString[0];
            grid_data(n);
        }
        void grid_data(string s)
        {
            if (s == null)
            {


                cn.da = new SqlDataAdapter("select * from question", cn.connect());
                DataTable dt = new DataTable();
                cn.da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            else
            {
                //cn.da = new SqlDataAdapter("select * from question where category='" + n + "'", cn.connect());
                //DataTable dt = new DataTable();
                //cn.da.Fill(dt);
                //GridView1.DataSource = dt;
                //GridView1.DataBind();

                cn.cmd = new SqlCommand("select * from question where category='" + n + "'", cn.connect());
                cn.dr = cn.cmd.ExecuteReader();
                DataTable dt = new DataTable();
                dt.Columns.Add("#");
                dt.Columns.Add("Branch");
                dt.Columns.Add("Question No");
                dt.Columns.Add("Option 1");
                dt.Columns.Add("Option 2");
                dt.Columns.Add("Option 3");
                dt.Columns.Add("Option 4");
                dt.Columns.Add("Answer");
                dt.Columns.Add("Question");
                int cont = 1;
                while (cn.dr.Read())
                {
                    DataRow row = dt.NewRow();
                    row["#"] = cn.dr["q_id"];
                    row["Branch"] = cn.dr["branch_id"];
                    row["Question No"] = cn.dr["q_num"];
                    row["Option 1"] = cn.dr["option1"];
                    row["Option 2"] = cn.dr["option2"];
                    row["Option 3"] = cn.dr["option3"];
                    row["Option 4"] = cn.dr["option4"];
                    row["Answer"] = cn.dr["answer"];
                    row["Question"] = cn.dr["question"];
                    dt.Rows.Add(row);
                    cont++;
                }
                GridView1.DataSource = dt;
                GridView1.DataBind();


            }
        }
    }
}

