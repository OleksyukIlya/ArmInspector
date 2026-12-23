using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class Certificates : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) BindGrid();
        }

        protected void Filter_Changed(object sender, EventArgs e) => BindGrid();

        private void BindGrid()
        {
            var sql = @"SELECT c.id, c.certificate_number, a.name AS aerodrome_name,
                               i.full_name AS inspector_name, c.status, c.issue_date, c.expiry_date
                        FROM certificate c
                        JOIN inspection ins ON ins.id = c.inspection_id
                        JOIN aerodrome a ON a.id = ins.aerodrome_id
                        JOIN inspector i ON i.id = ins.inspector_id
                        WHERE 1=1";
            var ps = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                sql += " AND c.status = @s";
                ps.Add(Db.P("@s", ddlStatus.SelectedValue));
            }
            sql += " ORDER BY c.expiry_date";

            gvCertificates.DataSource = Db.Query(sql, ps.ToArray());
            gvCertificates.DataBind();
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRow")
            {
                Response.Redirect($"CertificateEdit.aspx?id={e.CommandArgument}");
            }
            else if (e.CommandName == "DeleteRow")
            {
                try
                {
                    Db.Exec("DELETE FROM certificate WHERE id=@id",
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