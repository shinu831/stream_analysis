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
    public partial class WebForm19 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        op_question opl = new op_question();
        string n;

        protected void Page_Load(object sender, EventArgs e)
        {
            n = Request.QueryString["category"];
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

               
                    cn.cmd = new SqlCommand("select * from question where category=@category", cn.connect());
                cn.cmd.Parameters.AddWithValue("@category", s);
                cn.dr = cn.cmd.ExecuteReader();
                    DataTable dt = new DataTable();
                    dt.Columns.Add("#");
                //dt.Columns.Add("Branch");
                dt.Columns.Add("Category");
                    dt.Columns.Add("Question No");
                dt.Columns.Add("Question");
                dt.Columns.Add("Option 1");
                dt.Columns.Add("Option 2");
                dt.Columns.Add("Option 3");
                dt.Columns.Add("Option 4");
                    dt.Columns.Add("Answer");
                    int cont = 1;
                    while (cn.dr.Read())
                    {
                        DataRow row = dt.NewRow();
                        row["#"] = cn.dr["q_id"];
                    //row["Branch"] = cn.dr["branch_id"];
                    row["Category"] = cn.dr["category"];
                        row["Question No"] = cn.dr["q_num"];
                    row["Question"] = cn.dr["question"];

                    row["Option 1"] = cn.dr["option1"];
                    row["Option 2"] = cn.dr["option2"];
                    row["Option 3"] = cn.dr["option3"];
                    row["Option 4"] = cn.dr["option4"];
                        row["Answer"] = cn.dr["answer"];
                        dt.Rows.Add(row);
                        cont++;
                    }
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                



            }





        }
        void handle_redirect(string category)
        {
            switch (category.ToLower())
            {
                case "Science":
                    Response.Redirect("science_questions.aspx");
                    break;
                case "Commerce":
                    Response.Redirect("commerce_questions.aspx");
                    break;
                case "Humanities":
                    Response.Redirect("humanities_questions.aspx");
                    break;
                default:
                    // If category is not specified, redirect to a default page or show an error message
                    Response.Redirect("all_questions.aspx");
                    break;
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int i = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "del")
            {
                opl.delete_question(Convert.ToInt32(GridView1.Rows[i].Cells[2].Text));
                grid_data(n);
            }
            if (e.CommandName == "upd")
            {
                Response.Redirect("edit_question.aspx?a=" + GridView1.Rows[i].Cells[2].Text);
            }
        }
    }
}
