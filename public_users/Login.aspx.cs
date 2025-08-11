using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DAL_streamanalysis.entities;
using BLL_streamanalysis.operation;
using stream_analysis.DB;
using System.Data.SqlClient;

namespace stream_analysis.public_users
{
	public partial class WebForm1 : System.Web.UI.Page
	{
        db_connection cn = new db_connection();
        

        


               

		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void btn_sign_Click(object sender, EventArgs e)
        {
            //et_login a = new et_login();
            //a.uname = txt_uname.Text;
            //a.pswd = txt_pswd.Text;
            //op_login op = new op_login();
            //op.login_insert(a);
            //Response.Write("<script>alert('clicked');</script>");

            string roles;
            cn.cmd = new SqlCommand("select * from login where uname=@uname and pswd=@pswd", cn.connect());
            cn.cmd.Parameters.AddWithValue("@uname", txt_uname.Text);
            cn.cmd.Parameters.AddWithValue("@pswd", txt_pswd.Text);
            SqlDataReader rdr = cn.cmd.ExecuteReader();
            if (rdr.Read())
            {


                Session["uname"] = txt_uname.Text;


                roles = rdr.GetString(3);

                if (roles == "admin")
                {
                    Response.Redirect("../admin/dash.aspx");
                }
                else if (roles == "user")
                {
               
                    Response.Redirect("../user/dashbord.aspx");

                }
        
                else
                {
                    //Response.Redirect("Login.aspx");
                    Response.Write("<script>alert('No user exist');</script>");
                }
            }
            else
            {
                // Response.Redirect("Login.aspx");
                Response.Write("<script>alert('Error in login details. please check it');</script>");
            }


        }
    }
}