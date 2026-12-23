using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class Inspectors : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) BindGrid();
        }

        protected void Filter_Changed(object sender, EventArgs e) => BindGrid();

        private void BindGrid()
        {
            var sql = "SELECT id, full_name, email, certificate_number, is_active FROM inspector WHERE 1=1";
            var ps = new List<SqlParameter>();

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                sql += " AND (full_name LIKE @q OR email LIKE @q)";
                ps.Add(Db.P("@q", "%" + txtSearch.Text.Trim() + "%"));
            }
            if (chkOnlyActive.Checked)
                sql += " AND is_active = 1";

            sql += " ORDER BY full_name";

            gvInspectors.DataSource = Db.Query(sql, ps.ToArray());
            gvInspectors.DataBind();
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                Response.Redirect($"InspectorEdit.aspx?id={e.CommandArgument}");
            }
            else if (e.CommandName == "DeleteRow")
            {
                try
                {
                    Db.Exec("DELETE FROM inspector WHERE id=@id",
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