using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.admin
{
	public partial class WebForm27 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}
        protected void btn_go_Click(object sender, EventArgs e)
        {
            Response.Redirect("add_question.aspx?a=10th");
        }

        protected void btn1_go_Click(object sender, EventArgs e)
        {
            Response.Redirect("add_question.aspx?a=plus two");

        }
    }
}