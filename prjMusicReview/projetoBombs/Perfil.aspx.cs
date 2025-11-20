using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace projetoBombs
{
    public partial class HomeLogin : System.Web.UI.Page
    {
        ClasseConexao xx;
        DataTable ds;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    xx = new ClasseConexao();
                    ds = new DataTable();
                    ds = xx.executarSQL("select * from contatos");
                    repeaterResenha.DataSource = ds;
                    repeaterResenha.DataBind();
                }
                catch (Exception) { }
            }
        }
    }
}