using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace projetoBombs
{
    public partial class home : System.Web.UI.Page
    {
        ClasseConexao con;
        DataTable dt;

        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                con = new ClasseConexao();
                dt = con.executarSQL("select * from tblMusica");
                musicasInfo.DataSource = dt;
                musicasInfo.DataBind();
            }

        }
    }
}