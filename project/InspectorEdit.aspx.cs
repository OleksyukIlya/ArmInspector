using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ArmInspector
{
    public partial class InspectorEdit : System.Web.UI.Page
    {
        private int? Id
        {
            get => int.TryParse(Request.QueryString["id"], out var v) ? v : (int?)null;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Id.HasValue)
            {
                var dt = Db.Query("SELECT * FROM inspector WHERE id=@id", Db.P("@id", Id.Value));
                if (dt.Rows.Count == 1)
                {
                    var r = dt.Rows[0];
                    litTitle.Text = "Редактирование инспектора";
                    txtFullName.Text = r["full_name"].ToString();
                    txtEmail.Text = r["email"].ToString();
                    txtCertNumber.Text = r["certificate_number"]?.ToString();
                    chkActive.Checked = Convert.ToBoolean(r["is_active"]);
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            var certNum = string.IsNullOrWhiteSpace(txtCertNumber.Text)
                ? (object)DBNull.Value : txtCertNumber.Text.Trim();

            try
            {
                if (Id.HasValue)
                {
                    Db.Exec(
                        "UPDATE inspector SET full_name=@f, email=@e, certificate_number=@c, is_active=@a WHERE id=@id",
                        Db.P("@f", txtFullName.Text.Trim()),
                        Db.P("@e", txtEmail.Text.Trim()),
                        Db.P("@c", certNum),
                        Db.P("@a", chkActive.Checked ? 1 : 0),
                        Db.P("@id", Id.Value));
                }
                else
                {
                    Db.Exec(
                        "INSERT INTO inspector(full_name, email, certificate_number, is_active) " +
                        "VALUES (@f, @e, @c, @a)",
                        Db.P("@f", txtFullName.Text.Trim()),
                        Db.P("@e", txtEmail.Text.Trim()),
                        Db.P("@c", certNum),
                        Db.P("@a", chkActive.Checked ? 1 : 0));
                }
                Response.Redirect("Inspectors.aspx");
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