using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class NonconformityEdit : System.Web.UI.Page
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
                BindEquipment();
                if (Id.HasValue)
                {
                    var dt = Db.Query("SELECT * FROM nonconformity WHERE id=@id", Db.P("@id", Id.Value));
                    if (dt.Rows.Count == 1)
                    {
                        var r = dt.Rows[0];
                        litTitle.Text = "Редактирование несоответствия";
                        ddlInspection.SelectedValue = r["inspection_id"].ToString();
                        ddlEquipment.SelectedValue = r["equipment_id"] == DBNull.Value ? "" : r["equipment_id"].ToString();
                        txtDescription.Text = r["description"].ToString();
                        ddlSeverity.SelectedValue = r["severity"].ToString();
                        txtDueDate.Text = r["due_date"] == DBNull.Value ? "" : Convert.ToDateTime(r["due_date"]).ToString("yyyy-MM-dd");
                        ddlStatus.SelectedValue = r["status"].ToString();
                    }
                }
            }
        }

        private void BindInspections()
        {
            var dt = Db.Query("SELECT id, inspection_date FROM inspection ORDER BY inspection_date DESC");
            ddlInspection.DataSource = dt;
            ddlInspection.DataTextField = "inspection_date";
            ddlInspection.DataValueField = "id";
            ddlInspection.DataBind();
            ddlInspection.Items.Insert(0, new ListItem("-- выберите проверку --", ""));
        }

        private void BindEquipment()
        {
            var dt = Db.Query("SELECT id, designation FROM light_equipment ORDER BY designation");
            ddlEquipment.DataSource = dt;
            ddlEquipment.DataTextField = "designation";
            ddlEquipment.DataValueField = "id";
            ddlEquipment.DataBind();
            ddlEquipment.Items.Insert(0, new ListItem("-- не указано --", ""));
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            if (string.IsNullOrEmpty(ddlInspection.SelectedValue))
            {
                vs.Visible = true;
                vs.HeaderText = "Выберите проверку";
                vs.DisplayMode = ValidationSummaryDisplayMode.SingleParagraph;
                return;
            }

            var equipment = string.IsNullOrEmpty(ddlEquipment.SelectedValue)
                ? (object)DBNull.Value : int.Parse(ddlEquipment.SelectedValue);
            var due = string.IsNullOrEmpty(txtDueDate.Text)
                ? (object)DBNull.Value : txtDueDate.Text;

            try
            {
                if (Id.HasValue)
                {
                    Db.Exec(
                        "UPDATE nonconformity SET inspection_id=@i, equipment_id=@e, description=@d, " +
                        "severity=@sev, due_date=@due, status=@st WHERE id=@id",
                        Db.P("@i", int.Parse(ddlInspection.SelectedValue)),
                        Db.P("@e", equipment),
                        Db.P("@d", txtDescription.Text.Trim()),
                        Db.P("@sev", ddlSeverity.SelectedValue),
                        Db.P("@due", due),
                        Db.P("@st", ddlStatus.SelectedValue),
                        Db.P("@id", Id.Value));
                }
                else
                {
                    Db.Exec(
                        "INSERT INTO nonconformity(inspection_id, equipment_id, description, " +
                        "severity, due_date, status) VALUES (@i, @e, @d, @sev, @due, @st)",
                        Db.P("@i", int.Parse(ddlInspection.SelectedValue)),
                        Db.P("@e", equipment),
                        Db.P("@d", txtDescription.Text.Trim()),
                        Db.P("@sev", ddlSeverity.SelectedValue),
                        Db.P("@due", due),
                        Db.P("@st", ddlStatus.SelectedValue));
                }
                Response.Redirect("Nonconformities.aspx");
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