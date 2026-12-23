using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class Equipment : System.Web.UI.Page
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
            var sql = @"SELECT e.id, a.name AS aerodrome_name, e.designation,
                               e.equipment_type, e.manufacturer, e.status
                        FROM light_equipment e
                        JOIN aerodrome a ON a.id = e.aerodrome_id
                        WHERE 1=1";
            var ps = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(ddlAerodrome.SelectedValue))
            {
                sql += " AND e.aerodrome_id = @aid";
                ps.Add(Db.P("@aid", int.Parse(ddlAerodrome.SelectedValue)));
            }
            if (!string.IsNullOrEmpty(ddlType.SelectedValue))
            {
                sql += " AND e.equipment_type = @t";
                ps.Add(Db.P("@t", ddlType.SelectedValue));
            }
            sql += " ORDER BY a.name, e.designation";

            gvEquipment.DataSource = Db.Query(sql, ps.ToArray());
            gvEquipment.DataBind();
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                Response.Redirect($"EquipmentEdit.aspx?id={e.CommandArgument}");
            }
            else if (e.CommandName == "DeleteRow")
            {
                try
                {
                    Db.Exec("DELETE FROM light_equipment WHERE id=@id",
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