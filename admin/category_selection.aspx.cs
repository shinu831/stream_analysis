using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.admin
{
	public partial class WebForm42 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void btnScience_Click(object sender, EventArgs e)
        {
			Response.Redirect("science_desc.aspx");
        }

        protected void btnHumanities_Click(object sender, EventArgs e)
        {
            Response.Redirect("human.aspx");

        }

        protected void btnCommerce_Click(object sender, EventArgs e)
        {
            Response.Redirect("commerce_desc.aspx");

        }
    }
}