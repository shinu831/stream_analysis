using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace stream_analysis.DB
{
	public class db_connection
	{
        public SqlConnection conn;
        public SqlCommand cmd;
        public SqlDataReader dr;
        public SqlDataAdapter da;

        public SqlConnection connect()
        {
            conn = new SqlConnection(@"Data Source=DESKTOP-GARLJAI;Initial Catalog=stream_analysis;Integrated Security=True;Encrypt=False");
            conn.Open();
            return conn;
        }
    }
}