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
	public partial class WebForm2 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        int ab = 0;

        protected void Page_Load(object sender, EventArgs e)
		{
            ab = Convert.ToInt32(Request.QueryString[0]);
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from question where q_id=@q_id", cn.connect());
                cn.cmd.Parameters.AddWithValue("@q_id", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                    //txt_branch.Text = cn.dr.GetString(1);
                    drop.Text = cn.dr.GetString(2);
                    q_num.Text = cn.dr.GetString(3);
                    txt_question.Text = cn.dr.GetString(4);
                    option1.Text = cn.dr.GetString(5);
                    option2.Text = cn.dr.GetString(6);
                    option3.Text = cn.dr.GetString(7);
                    option4.Text = cn.dr.GetString(8);
                    //txt_answ.Text = cn.dr.GetString(9);
                    txt_answ.Text = cn.dr["answer"].ToString();
                    //txt_id.Text = cn.dr.GetString(10);



                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            et_question el = new et_question();
            //el.branch_id = txt_branch.Text;
            el.category = drop.Text;

            el.q_num = q_num.Text;
            el.question = txt_question.Text;

            el.option1 = option1.Text;
            el.option2 = option2.Text;
            el.option3 = option3.Text;
            el.option4 = option4.Text;
            el.answer = txt_answ.Text;
            //el.r_id = txt_id.Text;

            op_question op = new op_question();
            op.question_update(el, ab);
            Response.Redirect("view_question.aspx?a=" + drop.Text);
        }
    }
}