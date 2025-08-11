using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using stream_analysis.DB;


namespace stream_analysis.user
{
	public partial class WebForm39 : System.Web.UI.Page
	{
        DataTable dt = new DataTable();

        db_connection cn = new db_connection();
        protected void Page_Load(object sender, EventArgs e)
		{
            if (!IsPostBack)
            {
                BindGrid();
            }
        }
        public void BindGrid()
        {
            SqlDataAdapter adp = new SqlDataAdapter("select * from question",cn.connect());
            adp.Fill(dt);
            grdquestions.DataSource = dt;
            grdquestions.DataBind();
        }
        protected void grdquestions_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                RadioButtonList rdlstOptions = (RadioButtonList)e.Row.FindControl("rdlstOptions");
                HiddenField hdnquestionId = (HiddenField)e.Row.FindControl("hdnq_id");
                if (rdlstOptions != null && hdnquestionId != null)
                {
                    DataRow[] result = dt.Select("q_id=" + (Convert.ToInt32(hdnquestionId.Value)));
                    DataView view = new DataView();
                    view.Table = dt;
                    view.RowFilter = "q_id=" + (Convert.ToInt32(hdnquestionId.Value));
                    if (view.Table.Rows.Count > 0)
                    {
                        DataTable dt1 = new DataTable();
                        dt1 = view.ToTable();
                    }
                }
            }
        }
    }
}
