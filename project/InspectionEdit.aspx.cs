using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class InspectionEdit : System.Web.UI.Page
    {
        private int? Id
        {
            get => int.TryParse(Request.QueryString["id"], out var v) ? v : (int?)null;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindAerodromes();
                BindInspectors();
                if (Id.HasValue)
                {
                    var dt = Db.Query("SELECT * FROM inspection WHERE id=@id", Db.P("@id", Id.Value));
                    if (dt.Rows.Count == 1)
                    {
                        var r = dt.Rows[0];
                        litTitle.Text = "Редактирование проверки";
                        ddlAerodrome.SelectedValue = r["aerodrome_id"].ToString();
                        ddlInspector.SelectedValue = r["inspector_id"].ToString();
                        txtDate.Text = Convert.ToDateTime(r["inspection_date"]).ToString("yyyy-MM-dd");
                        ddlType.SelectedValue = r["inspection_type"].ToString();
                        ddlResult.SelectedValue = r["result"] == DBNull.Value ? "" : r["result"].ToString();
                        txtNote.Text = r["note"]?.ToString();
                    }
                }
            }
        }

        private void BindAerodromes()
        {
            ddlAerodrome.DataSource = Db.Query("SELECT id, name FROM aerodrome ORDER BY name");
            ddlAerodrome.DataTextField = "name";
            ddlAerodrome.DataValueField = "id";
            ddlAerodrome.DataBind();
        }

        private void BindInspectors()
        {
            ddlInspector.DataSource = Db.Query("SELECT id, full_name FROM inspector ORDER BY full_name");
            ddlInspector.DataTextField = "full_name";
            ddlInspector.DataValueField = "id";
            ddlInspector.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            var result = string.IsNullOrEmpty(ddlResult.SelectedValue)
                ? (object)DBNull.Value : ddlResult.SelectedValue;
            var note = string.IsNullOrWhiteSpace(txtNote.Text)
                ? (object)DBNull.Value : txtNote.Text.Trim();

            try
            {
                if (Id.HasValue)
                {
                    Db.Exec(
                        "UPDATE inspection SET aerodrome_id=@a, inspector_id=@i, inspection_date=@d, " +
                        "inspection_type=@t, result=@r, note=@n WHERE id=@id",
                        Db.P("@a", int.Parse(ddlAerodrome.SelectedValue)),
                        Db.P("@i", int.Parse(ddlInspector.SelectedValue)),
                        Db.P("@d", txtDate.Text),
                        Db.P("@t", ddlType.SelectedValue),
                        Db.P("@r", result),
                        Db.P("@n", note),
                        Db.P("@id", Id.Value));
                }
                else
                {
                    Db.Exec(
                        "INSERT INTO inspection(aerodrome_id, inspector_id, inspection_date, " +
                        "inspection_type, result, note) VALUES (@a, @i, @d, @t, @r, @n)",
                        Db.P("@a", int.Parse(ddlAerodrome.SelectedValue)),
                        Db.P("@i", int.Parse(ddlInspector.SelectedValue)),
                        Db.P("@d", txtDate.Text),
                        Db.P("@t", ddlType.SelectedValue),
                        Db.P("@r", result),
                        Db.P("@n", note));
                }
                Response.Redirect("Inspections.aspx");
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