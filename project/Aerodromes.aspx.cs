using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using WebGrease.Activities;

namespace ArmInspector
{
    public partial class Aerodromes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) BindGrid();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e) => BindGrid();
        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e) => BindGrid();
        protected void btnRefresh_Click(object sender, EventArgs e) => BindGrid();

        private void BindGrid()
        {
            var sql = "SELECT id, name, icao_code, category, is_active FROM aerodrome WHERE 1=1";
            var ps = new List<SqlParameter>();

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                sql += " AND (name LIKE @q OR icao_code LIKE @q)";
                ps.Add(Db.P("@q", "%" + txtSearch.Text.Trim() + "%"));
            }
            if (!string.IsNullOrWhiteSpace(ddlCategory.SelectedValue))
            {
                sql += " AND category = @cat";
                ps.Add(Db.P("@cat", ddlCategory.SelectedValue));
            }
            sql += " ORDER BY name";

            gvAerodromes.DataSource = Db.Query(sql, ps.ToArray());
            gvAerodromes.DataBind();
        }

        protected void gvAerodromes_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                Response.Redirect($"AerodromeEdit.aspx?id={e.CommandArgument}");
            }
            else if (e.CommandName == "DeleteRow")
            {
                try
                {
                    Db.Exec("DELETE FROM aerodrome WHERE id=@id",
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