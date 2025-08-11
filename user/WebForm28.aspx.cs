using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace stream_analysis.user
{
	public partial class WebForm28 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            if (!IsPostBack)
            {
                string connStr = "Data Source=.;Initial Catalog=YourDatabase;Integrated Security=True";
                string query = "SELECT QuestionText, OptionA, OptionB, OptionC, CorrectAnswer FROM question";
                List<object[]> questions = new List<object[]>();

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                    {
                        questions.Add(new object[]
                        {
                            reader["Question Number"].ToString(),
                        reader["QuestionText"].ToString(),
                        reader["OptionA"].ToString(),
                        reader["OptionB"].ToString(),
                        reader["OptionC"].ToString(),
                        reader["CorrectAnswer"].ToString()
                        });
                    }
                }

                // Convert questions to JSON format
                var serializer = new System.Web.Script.Serialization.JavaScriptSerializer();
                string json = serializer.Serialize(question);

                // Register the script
                string script = $"<script type='text/javascript'>var question = {json};</script>";
                ClientScript.RegisterStartupScript(this.GetType(), "questionScript", script);
            }
        }
</script>
	}
}
	