using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_streamanalysis.operation;
using DAL_streamanalysis.entities;
using stream_analysis.DB;

namespace stream_analysis.user
{
	public partial class WebForm37 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();

        protected void Page_Load(object sender, EventArgs e)
		{
          
            string ab = Session["uname"].ToString();
            if (!IsPostBack)
            {
                cn.cmd = new SqlCommand("select * from registration inner join result on registration.unq_id=result.uname", cn.connect());
                cn.cmd.Parameters.AddWithValue("@uname", ab);
                cn.dr = cn.cmd.ExecuteReader();
                if (cn.dr.Read())
                {
                  
                    txt_uname.Text = cn.dr.GetString(4);
                    txt_mail.Text = cn.dr.GetString(2);
                    txt_test_mark.Text = cn.dr.GetString(10);
                    txt_category.Text = cn.dr.GetString(8);
                    //txt_strm.Text = cn.dr.GetString(13);
                }

            }

        }
      
    }
}