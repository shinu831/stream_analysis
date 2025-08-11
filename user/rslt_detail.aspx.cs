using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.user
{
	public partial class WebForm32 : System.Web.UI.Page
	{
        int ab;
        string bc ;
            string cd;
        db_connection cn = new db_connection();

        protected void Page_Load(object sender, EventArgs e)
		{
            ab = Convert.ToInt32(Request.QueryString[0]);
            bc= Request.QueryString[0];
            cd=Request.QueryString[0];

            //string ab = Session["uname"].ToString();
            bc = "twenth";
            cd = "Plus Two";
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from result where rslt_id=@rslt_id and (category=@category1 or category=@category2)order by rslt_id desc", cn.connect());
                cn.cmd.Parameters.AddWithValue("@rslt_id", ab);
                cn.cmd.Parameters.AddWithValue("@category1", bc);
                cn.cmd.Parameters.AddWithValue("@category2", cd);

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

                    txt_per.Text = percentage.ToString("F2") + "%";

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

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("../user/view_result.aspx");

        }
    }
}