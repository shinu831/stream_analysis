using stream_analysis.DB;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.user
{
    public partial class WebForm34 : System.Web.UI.Page
    {
        db_connection cn = new db_connection();
        string ab;
        protected void Page_Load(object sender, EventArgs e)
        {
            //ab = Convert.ToInt32(Request.QueryString[0]);

            ab = Request.QueryString[0];
            grid_data();
            //grid_data1();

        }
        void grid_data()
        {

            cn.cmd = new SqlCommand("select * FROM main_stream INNER JOIN guides ON main_stream.main_strm_id = guides.main_strm_id  WHERE main_stream.clg_id = @strm_name", cn.connect());
            cn.cmd.Parameters.AddWithValue("@strm_name", ab);

            cn.dr = cn.cmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Columns.Add("#");
            //dt.Columns.Add("College Name");
            //dt.Columns.Add("College Address");
            //dt.Columns.Add("Phone Number");
            //dt.Columns.Add("Email");
            //dt.Columns.Add("File Upload");
            dt.Columns.Add("Guide Name");
            dt.Columns.Add("Qualification");
            dt.Columns.Add("Mobile Number");
            dt.Columns.Add("Email Address");
            dt.Columns.Add("Stream Name");
            dt.Columns.Add("Description");
         




            int cont = 1;
            while (cn.dr.Read())
            {
                DataRow row = dt.NewRow();
                row["#"] = cont;

                //row["College Name"] = cn.dr["clg_name"];
                //row["College Address"] = cn.dr["clg_address"];
                //row["Phone Number"] = cn.dr["phone_num"];
                //row["Email"] = cn.dr["email"];
                //row["File Upload"] = cn.dr["file_upload"];
                row["Guide Name"] = cn.dr["guide_name"];
                row["Qualification"] = cn.dr["qualification"];
                row["Mobile Number"] = cn.dr["phone_number"];
                row["Email Address"] = cn.dr["email"];
                row["Stream Name"] = cn.dr["strm_name"];
                row["Description"] = cn.dr["description"];


                dt.Rows.Add(row);
                cont++;
            }
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

        //void grid_data1()
        //{

        //    cn.cmd = new SqlCommand("select * from main_stream inner join guides on main_stream.clg_id=guides.clg_id ", cn.connect());
        //    cn.dr = cn.cmd.ExecuteReader();
        //    DataTable dt = new DataTable();
        //    dt.Columns.Add("#");
        //    dt.Columns.Add("Stream Name");
        //    dt.Columns.Add("Description");
        //    dt.Columns.Add("Guide Name");
        //    dt.Columns.Add("Qualification");
        //    dt.Columns.Add("Phone Number");
        //    dt.Columns.Add("Email Address");




        //    int cont = 1;
        //    while (cn.dr.Read())
        //    {
        //        DataRow row = dt.NewRow();
        //        row["#"] = cont;
        //        row["Stream Name"] = cn.dr["strm_name"];
        //        row["Description"] = cn.dr["description"];
        //        row["Guide Name"] = cn.dr["guide_name"];

        //        row["Qualification"] = cn.dr["qualification"];

        //        row["Phone Number"] = cn.dr["phone_number"];
        //        row["Email Address"] = cn.dr["email"];




        //        dt.Rows.Add(row);
        //        cont++;
        //    }
        //    Repeater2.DataSource = dt;
        //    Repeater2.DataBind();


        }

    }

