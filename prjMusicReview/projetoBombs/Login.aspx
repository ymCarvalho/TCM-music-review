<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="projetoBombs.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label3" runat="server" Text="Login"></asp:Label>
            <main>
                <asp:Label ID="Label1" runat="server" Text="Usuario:"></asp:Label>
                <asp:TextBox ID="txtUser" runat="server"></asp:TextBox>

                <asp:Label ID="Label2" runat="server" Text="Senha:"></asp:Label>
                <asp:TextBox ID="txtPassword" runat="server"></asp:TextBox>

                 <asp:Button ID="btnSend" runat="server" Text="Login" />

                <asp:Button ID="BtnSwitch" runat="server" Text="Não tem cadastro? Clique aqui." OnClick="BtnSwitch_Click" />
            </main>
        </div>
    </form>
</body>
</html>
