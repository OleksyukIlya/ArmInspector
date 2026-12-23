using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class CertificateEdit : System.Web.UI.Page
    {
        private int? Id
        {
            get => int.TryParse(Request.QueryString["id"], out var v) ? v : (int?)null;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindInspections();
                if (Id.HasValue)
                {
                    var dt = Db.Query("SELECT * FROM certificate WHERE id=@id", Db.P("@id", Id.Value));
                    if (dt.Rows.Count == 1)
                    {
                        var r = dt.Rows[0];
                        litTitle.Text = "Редактирование сертификата";
                        txtNumber.Text = r["certificate_number"].ToString();
                        ddlInspection.SelectedValue = r["inspection_id"].ToString();
                        txtIssue.Text = Convert.ToDateTime(r["issue_date"]).ToString("yyyy-MM-dd");
                        txtExpiry.Text = Convert.ToDateTime(r["expiry_date"]).ToString("yyyy-MM-dd");
                        ddlStatus.SelectedValue = r["status"].ToString();
                    }
                }
            }
        }

        private void BindInspections()
        {
            var dt = Db.Query(
                "SELECT id, inspection_date, aerodrome_id FROM inspection WHERE result = 'compliant' ORDER BY inspection_date DESC");
            ddlInspection.DataSource = dt;
            ddlInspection.DataTextField = "inspection_date";
            ddlInspection.DataValueField = "id";
            ddlInspection.DataBind();
            ddlInspection.Items.Insert(0, new ListItem("-- выберите проверку --", ""));
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            if (string.IsNullOrEmpty(ddlInspection.SelectedValue))
            {
                vs.Visible = true;
                vs.HeaderText = "Выберите проверку с результатом compliant";
                vs.DisplayMode = ValidationSummaryDisplayMode.SingleParagraph;
                return;
            }

            try
            {
                if (Id.HasValue)
                {
                    Db.Exec(
                        "UPDATE certificate SET certificate_number=@n, inspection_id=@i, " +
                        "issue_date=@is, expiry_date=@ex, status=@s WHERE id=@id",
                        Db.P("@n", txtNumber.Text.Trim()),
                        Db.P("@i", int.Parse(ddlInspection.SelectedValue)),
                        Db.P("@is", txtIssue.Text),
                        Db.P("@ex", txtExpiry.Text),
                        Db.P("@s", ddlStatus.SelectedValue),
                        Db.P("@id", Id.Value));
                }
                else
                {
                    Db.Exec(
                        "INSERT INTO certificate(certificate_number, inspection_id, issue_date, " +
                        "expiry_date, status) VALUES (@n, @i, @is, @ex, @s)",
                        Db.P("@n", txtNumber.Text.Trim()),
                        Db.P("@i", int.Parse(ddlInspection.SelectedValue)),
                        Db.P("@is", txtIssue.Text),
                        Db.P("@ex", txtExpiry.Text),
                        Db.P("@s", ddlStatus.SelectedValue));
                }
                Response.Redirect("Certificates.aspx");
            }
            catch (SqlException ex)
            {
                vs.Visible = true;
                vs.HeaderText = "Ошибка: " + ex.Message;
                vs.DisplayMode = ValidationSummaryDisplayMode.SingleParagraph;
            }
        }
    }
}