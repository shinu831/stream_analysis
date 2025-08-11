using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.NetworkInformation;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace stream_analysis.user
{
	public partial class WebForm38 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
			if (Request.QueryString["timeout"] != null)
			{
                lbstatus.Text = "You test time expired, please try again!";
			}
		}
	}
}