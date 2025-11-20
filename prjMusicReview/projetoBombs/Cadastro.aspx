<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cadastro.aspx.cs" Inherits="projetoBombs.Cadastro" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link rel="stylesheet" type="text/css" href="Login-Cadastro.css" />

</head>
<body>
    <form id="form1" runat="server">
                <div>
            <main>
                <asp:Label ID="Label4" runat="server" Text="Cadastro"></asp:Label>

                <asp:Label ID="Label5" runat="server" Text="Usuario:"></asp:Label>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

                <asp:Label ID="Label6" runat="server" Text="Senha:"></asp:Label>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>

                <asp:Button ID="Button1" runat="server" Text="Cadastrar" />
                <asp:Button ID="BtnSwitch" runat="server" Text="Não tem cadastro? Clique aqui." OnClick="BtnSwitch_Click" />
            
            </main>
        </div>
    </form>
</body>
</html>
