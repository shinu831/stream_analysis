using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.admin
{
    public partial class WebForm40 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        int ab;
        protected void Page_Load(object sender, EventArgs e)
        {
            //int ab = 10005;
            ab = Convert.ToInt32(Request.QueryString[0]);
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from result where rslt_id=@rslt_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@rslt_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    txt_name.Text = cn.dr.GetString(1);
                    txt_uid.Text = cn.dr.GetString(2);
                    txt_cat.Text = cn.dr.GetString(3);
                    txt_total_mark.Text = cn.dr.GetString(4);
                    txt_test_mark.Text = cn.dr.GetString(5);
                    txt_date.Text = cn.dr.GetString(6);
                    txt_time.Text = cn.dr.GetString(7);
                    txt_stream.Text = cn.dr.GetString(8);
                   
                   




                    int totalMark = int.Parse(txt_total_mark.Text);
                    int mark = int.Parse(txt_test_mark.Text);

                    double percentage = (double)mark / totalMark * 100;

                    txt_per.Text =   percentage.ToString("F2") + "%";



                    if (percentage >= 90)
                    {
                        txt_stream.Text = "Excellent Performance";
                        txt_status.Text = "You have outstanding marks!";
                    }
                    else if (percentage >= 75)
                    {
                        txt_stream.Text = "Very Good Performance";
                        txt_status.Text = "You are eligible for top streams.";
                    }
                    else if (percentage >= 60)
                    {
                        txt_stream.Text = "Good Performance";
                        txt_status.Text = "You are eligible for good streams.";
                    }
                    else if (percentage >= 45)
                    {
                        txt_stream.Text = "Average Performance";
                        txt_status.Text = "You may need improvement.";
                    }
                    else
                    {
                        txt_stream.Text = "Not Eligible";
                        txt_status.Text = "Marks too low, not eligible.";
                    }
                }
            }
        }

       

        protected void Button1_Click(object sender, EventArgs e)
        {

            et_result a = new et_result();
            a.uname = txt_name.Text;
            a.u_id = txt_uid.Text;
            a.category = txt_cat.Text;
            a.total_mark = txt_total_mark.Text;
            a.test_mark = txt_test_mark.Text;
            a.date = txt_date.Text;
            a.time = txt_time.Text;
            a.stream = txt_stream.Text;
           

            op_result op = new op_result();
            op.result_insert(a);
            Response.Write("<script>alert('clicked');</script>");

        }
    }
}