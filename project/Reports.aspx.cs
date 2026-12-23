using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class Reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlR1Inspector.DataSource = Db.Query("SELECT id, full_name FROM inspector ORDER BY full_name");
                ddlR1Inspector.DataTextField = "full_name";
                ddlR1Inspector.DataValueField = "id";
                ddlR1Inspector.DataBind();
                ddlR1Inspector.Items.Insert(0, new ListItem("(все)", ""));
                ShowPanel();
            }
        }

        protected void ddlReport_Changed(object sender, EventArgs e) => ShowPanel();

        private void ShowPanel()
        {
            pnlR1.Visible = ddlReport.SelectedValue == "R1";
            pnlR2.Visible = ddlReport.SelectedValue == "R2";
            pnlR3.Visible = ddlReport.SelectedValue == "R3";
        }

        protected void btnRun_Click(object sender, EventArgs e)
        {
            DataTable dt = RunReport();
            gvReport.DataSource = dt;
            gvReport.DataBind();
            lblEmpty.Visible = dt.Rows.Count == 0;
            lblEmpty.Text = dt.Rows.Count == 0 ? "Данных по заданным параметрам нет." : "";
        }

        private DataTable RunReport()
        {
            using (var conn = new SqlConnection(
                System.Configuration.ConfigurationManager
                    .ConnectionStrings["ArmInspector"].ConnectionString))
            {
                conn.Open();
                SqlCommand cmd;

                if (ddlReport.SelectedValue == "R1")
                {
                    cmd = new SqlCommand("sp_report_r1", conn) { CommandType = CommandType.StoredProcedure };
                    cmd.Parameters.Add(Db.P("@status",
                        string.IsNullOrEmpty(ddlR1Status.SelectedValue) ? null : ddlR1Status.SelectedValue));
                    cmd.Parameters.Add(Db.P("@inspector_id",
                        string.IsNullOrEmpty(ddlR1Inspector.SelectedValue)
                            ? null : (object)int.Parse(ddlR1Inspector.SelectedValue)));
                }
                else if (ddlReport.SelectedValue == "R2")
                {
                    cmd = new SqlCommand("sp_report_r2", conn) { CommandType = CommandType.StoredProcedure };
                    cmd.Parameters.Add(Db.P("@date_from",
                        string.IsNullOrEmpty(txtFrom.Text) ? null : txtFrom.Text));
                    cmd.Parameters.Add(Db.P("@date_to",
                        string.IsNullOrEmpty(txtTo.Text) ? null : txtTo.Text));
                    cmd.Parameters.Add(Db.P("@category",
                        string.IsNullOrEmpty(ddlR2Category.SelectedValue) ? null : ddlR2Category.SelectedValue));
                    cmd.Parameters.Add(Db.P("@min_count", int.Parse(txtMinCount.Text)));
                }
                else
                {
                    cmd = new SqlCommand("sp_report_r3", conn) { CommandType = CommandType.StoredProcedure };
                    cmd.Parameters.Add(Db.P("@control_date",
                        string.IsNullOrEmpty(txtControl.Text) ? null : txtControl.Text));
                    cmd.Parameters.Add(Db.P("@threshold", int.Parse(txtThreshold.Text)));
                    cmd.Parameters.Add(Db.P("@severity",
                        string.IsNullOrEmpty(ddlSeverity.SelectedValue) ? null : ddlSeverity.SelectedValue));
                }

                var dt = new DataTable();
                new SqlDataAdapter(cmd).Fill(dt);
                return dt;
            }
        }

        protected void btnCsv_Click(object sender, EventArgs e)
        {
            var dt = RunReport();
            if (dt.Rows.Count == 0)
            {
                lblEmpty.Visible = true;
                lblEmpty.Text = "Нет данных для экспорта.";
                return;
            }

            var sb = new StringBuilder();
            for (int c = 0; c < dt.Columns.Count; c++)
                sb.Append((c > 0 ? ";" : "") + dt.Columns[c].ColumnName);
            sb.Append("\r\n");
            foreach (DataRow row in dt.Rows)
            {
                for (int c = 0; c < dt.Columns.Count; c++)
                    sb.Append((c > 0 ? ";" : "") + (row[c]?.ToString() ?? ""));
                sb.Append("\r\n");
            }

            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition",
                $"attachment; filename={ddlReport.SelectedValue}.csv");
            Response.ContentEncoding = Encoding.UTF8;
            Response.BinaryWrite(Encoding.UTF8.GetPreamble());
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}