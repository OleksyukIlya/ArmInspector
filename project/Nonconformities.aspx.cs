using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class Nonconformities : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) BindGrid();
        }

        protected void Filter_Changed(object sender, EventArgs e) => BindGrid();

        private void BindGrid()
        {
            var sql = @"SELECT n.id, a.name AS aerodrome_name, e.designation AS equipment,
                               n.description, n.severity, n.due_date, n.status
                        FROM nonconformity n
                        JOIN inspection ins ON ins.id = n.inspection_id
                        JOIN aerodrome a ON a.id = ins.aerodrome_id
                        LEFT JOIN light_equipment e ON e.id = n.equipment_id
                        WHERE 1=1";
            var ps = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(ddlSeverity.SelectedValue))
            {
                sql += " AND n.severity = @sev";
                ps.Add(Db.P("@sev", ddlSeverity.SelectedValue));
            }
            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                sql += " AND n.status = @st";
                ps.Add(Db.P("@st", ddlStatus.SelectedValue));
            }
            sql += " ORDER BY n.due_date";

            gvNonconformities.DataSource = Db.Query(sql, ps.ToArray());
            gvNonconformities.DataBind();
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                Response.Redirect($"NonconformityEdit.aspx?id={e.CommandArgument}");
            }
            else if (e.CommandName == "DeleteRow")
            {
                try
                {
                    Db.Exec("DELETE FROM nonconformity WHERE id=@id",
                            Db.P("@id", int.Parse(e.CommandArgument.ToString())));
                    lblError.Visible = false;
                    BindGrid();
                }
                catch (SqlException ex)
                {
                    lblError.Visible = true;
                    lblError.Text = "Удаление запрещено: " + ex.Message;
                }
            }
        }
    }
}