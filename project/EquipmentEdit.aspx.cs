using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class EquipmentEdit : System.Web.UI.Page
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
                if (Id.HasValue)
                {
                    var dt = Db.Query("SELECT * FROM light_equipment WHERE id=@id", Db.P("@id", Id.Value));
                    if (dt.Rows.Count == 1)
                    {
                        var r = dt.Rows[0];
                        litTitle.Text = "Редактирование оборудования";
                        ddlAerodrome.SelectedValue = r["aerodrome_id"].ToString();
                        ddlType.SelectedValue = r["equipment_type"].ToString();
                        txtDesignation.Text = r["designation"].ToString();
                        txtManufacturer.Text = r["manufacturer"]?.ToString();
                        txtInstallDate.Text = r["install_date"] == DBNull.Value ? "" : Convert.ToDateTime(r["install_date"]).ToString("yyyy-MM-dd");
                        txtCalibrationDate.Text = r["last_calibration_date"] == DBNull.Value ? "" : Convert.ToDateTime(r["last_calibration_date"]).ToString("yyyy-MM-dd");
                        ddlStatus.SelectedValue = r["status"].ToString();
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

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            var install = string.IsNullOrEmpty(txtInstallDate.Text) ? (object)DBNull.Value : txtInstallDate.Text;
            var calib = string.IsNullOrEmpty(txtCalibrationDate.Text) ? (object)DBNull.Value : txtCalibrationDate.Text;

            try
            {
                if (Id.HasValue)
                {
                    Db.Exec(
                        "UPDATE light_equipment SET aerodrome_id=@a, equipment_type=@t, " +
                        "designation=@d, manufacturer=@m, install_date=@i, " +
                        "last_calibration_date=@c, status=@s WHERE id=@id",
                        Db.P("@a", int.Parse(ddlAerodrome.SelectedValue)),
                        Db.P("@t", ddlType.SelectedValue),
                        Db.P("@d", txtDesignation.Text.Trim()),
                        Db.P("@m", txtManufacturer.Text.Trim()),
                        Db.P("@i", install),
                        Db.P("@c", calib),
                        Db.P("@s", ddlStatus.SelectedValue),
                        Db.P("@id", Id.Value));
                }
                else
                {
                    Db.Exec(
                        "INSERT INTO light_equipment(aerodrome_id, equipment_type, designation, " +
                        "manufacturer, install_date, last_calibration_date, status) " +
                        "VALUES (@a, @t, @d, @m, @i, @c, @s)",
                        Db.P("@a", int.Parse(ddlAerodrome.SelectedValue)),
                        Db.P("@t", ddlType.SelectedValue),
                        Db.P("@d", txtDesignation.Text.Trim()),
                        Db.P("@m", txtManufacturer.Text.Trim()),
                        Db.P("@i", install),
                        Db.P("@c", calib),
                        Db.P("@s", ddlStatus.SelectedValue));
                }
                Response.Redirect("Equipment.aspx");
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