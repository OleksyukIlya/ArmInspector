using System;

namespace ArmInspector
{
    public partial class CertificateHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var id = int.Parse(Request.QueryString["id"]);
                gvHistory.DataSource = Db.Query(
                    "SELECT changed_at, old_status, new_status, comment " +
                    "FROM certificate_status_history WHERE certificate_id=@id ORDER BY changed_at",
                    Db.P("@id", id));
                gvHistory.DataBind();
            }
        }
    }
}