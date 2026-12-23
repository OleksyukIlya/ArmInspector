using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class Inspections : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindAerodromes();
                BindGrid();
            }
        }

        private void BindAerodromes()
        {
            ddlAerodrome.DataSource = Db.Query("SELECT id, name FROM aerodrome ORDER BY name");
            ddlAerodrome.DataTextField = "name";
            ddlAerodrome.DataValueField = "id";
            ddlAerodrome.DataBind();
            ddlAerodrome.Items.Insert(0, new ListItem("Все аэродромы", ""));
        }

        protected void Filter_Changed(object sender, EventArgs e) => BindGrid();

        private void BindGrid()
        {
            var sql = @"SELECT ins.id, ins.inspection_date, a.name AS aerodrome_name,
                               i.full_name AS inspector_name, ins.inspection_type, ins.result
                        FROM inspection ins
                        JOIN aerodrome a ON a.id = ins.aerodrome_id
                        JOIN inspector i ON i.id = ins.inspector_id
                        WHERE 1=1";
            var ps = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(ddlAerodrome.SelectedValue))
            {
                sql += " AND ins.aerodrome_id = @aid";
                ps.Add(Db.P("@aid", int.Parse(ddlAerodrome.SelectedValue)));
            }
            if (!string.IsNullOrEmpty(ddlResult.SelectedValue))
            {
                sql += " AND ins.result = @r";
                ps.Add(Db.P("@r", ddlResult.SelectedValue));
            }
            sql += " ORDER BY ins.inspection_date DESC";

            gvInspections.DataSource = Db.Query(sql, ps.ToArray());
            gvInspections.DataBind();
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                Response.Redirect($"InspectionEdit.aspx?id={e.CommandArgument}");
            }
            else if (e.CommandName == "DeleteRow")
            {
                try
                {
                    Db.Exec("DELETE FROM inspection WHERE id=@id",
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