using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DAL_streamanalysis.entities;
using BLL_streamanalysis.operation;
using System.Net.Mail;
using System.Net;


namespace stream_analysis.public_users
{
	public partial class WebForm2 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void Button2_Click(object sender, EventArgs e)
        {
            // common code

            string pname = txt_uname.Text;;
            Random random = new Random();
            string pass = random.Next(100000, 10000000).ToString();


            string uname = pname.Substring(0, 3) + pass;
           


            et_registration a = new et_registration();
            a.usname = txt_uname.Text;
            a.email_address = txt_mail.Text;
            a.gender = RadioButtonList1.SelectedItem.Text;
            a.unq_id = uname;
            op_registration op = new op_registration();
            op.registration_insert(a);

            et_login l = new et_login();
            l.pswd = txt_pswd.Text;
            l.uname = uname;
            l.role = "user";
            op_login opl = new op_login();
            opl.login_insert(l);



            //Mailing


            MailMessage msg = new MailMessage();
            msg.From = new MailAddress("cloudservicemail@gmail.com");
            msg.To.Add(txt_mail.Text);
            msg.Subject = "Stream Account Creation Mail";
            msg.Body = "You are successfully completed registration proccess.your login details are <br/>";
            msg.Body += "<h3>Username : " + uname + "<br/> Password :" + txt_pswd.Text + "</h3>";



            SmtpClient smt = new SmtpClient();
            smt.Host = "smtp.gmail.com";
            System.Net.NetworkCredential ntwd = new NetworkCredential();
            ntwd.UserName = "cloudservicemail@gmail.com";
            ntwd.Password = "ffhaydgnffvbjplk";
            smt.UseDefaultCredentials = false;
            smt.Credentials = ntwd;
            smt.Port = 587;
            smt.EnableSsl = true;
            smt.Send(msg);

            Response.Write("<script>alert('Registration successfully');</script>");


           
        }

       

        protected void Button1_Click(object sender, EventArgs e)
        {
            //Response.Redirect("../public_users/Login.aspx");
        }
    }
}