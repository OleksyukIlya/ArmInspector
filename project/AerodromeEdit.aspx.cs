using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;   // <-- нужно для ValidationSummaryDisplayMode

namespace ArmInspector
{
    public partial class AerodromeEdit : System.Web.UI.Page
    {
        private int? Id
        {
            get => int.TryParse(Request.QueryString["id"], out var v) ? v : (int?)null;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Id.HasValue)
            {
                var dt = Db.Query("SELECT * FROM aerodrome WHERE id=@id", Db.P("@id", Id.Value));
                if (dt.Rows.Count == 1)
                {
                    var r = dt.Rows[0];
                    litTitle.Text = "Редактирование аэродрома";
                    txtName.Text = r["name"].ToString();
                    txtIcao.Text = r["icao_code"].ToString();
                    txtLocation.Text = r["location"]?.ToString();
                    ddlCategory.SelectedValue = r["category"].ToString();
                    chkActive.Checked = Convert.ToBoolean(r["is_active"]);
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                if (Id.HasValue)
                {
                    Db.Exec(
                        "UPDATE aerodrome SET name=@n, icao_code=@i, location=@l, " +
                        "category=@c, is_active=@a WHERE id=@id",
                        Db.P("@n", txtName.Text.Trim()),
                        Db.P("@i", txtIcao.Text.Trim().ToUpper()),
                        Db.P("@l", txtLocation.Text.Trim()),
                        Db.P("@c", ddlCategory.SelectedValue),
                        Db.P("@a", chkActive.Checked ? 1 : 0),
                        Db.P("@id", Id.Value));
                }
                else
                {
                    Db.Exec(
                        "INSERT INTO aerodrome(name, icao_code, location, category, is_active) " +
                        "VALUES (@n, @i, @l, @c, @a)",
                        Db.P("@n", txtName.Text.Trim()),
                        Db.P("@i", txtIcao.Text.Trim().ToUpper()),
                        Db.P("@l", txtLocation.Text.Trim()),
                        Db.P("@c", ddlCategory.SelectedValue),
                        Db.P("@a", chkActive.Checked ? 1 : 0));
                }
                Response.Redirect("Aerodromes.aspx");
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