using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.admin
{
	public partial class WebForm26 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            

		}

       

      
        protected void btn_add_Click(object sender, EventArgs e)
        {
            //    if (!IsPostBack)
            //    {

            et_question a = new et_question();
                //a.branch_id = txt_branch.Text;
                a.category = drop.Text;

                a.q_num = q_num.Text;
                a.question = txt_question.Text;

                a.option1 = option1.Text;
                a.option2 = option2.Text;
                a.option3 = option3.Text;
                a.option4 = option4.Text;
                a.answer = txt_answ.Text;
                //a.r_id = txt_id.Text;
                op_question op = new op_question();
                op.question_insert(a);
                Response.Write("<script>alert('clicked');</script>");
            //}
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            //txt_branch.Text="";
             drop.Text = " ";
            q_num.Text = " ";
            txt_question.Text = " ";
              option1.Text = " ";
            option2.Text = " ";
            option3.Text = " ";
             option4.Text = " ";
            txt_answ.Text = " ";
              //txt_id.Text = "";
        }
    }
}