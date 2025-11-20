<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomeLogin.aspx.cs" Inherits="projetoBombs.HomeLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Perfil</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
    <link rel="stylesheet" type="text/css" href="css/header.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">

        <header>
            <asp:Image ID="lblPerfil" runat="server" />

            <asp:Label class="lblHeader" ID="lblMusicas" runat="server" Text="VibeRate"></asp:Label>
            <asp:Label class="lblHeader" ID="lblPesquisa" runat="server" Text="⌕"></asp:Label>
        </header>


        <div id="container">
            <div id="perfil">
                <div id="infoPerfil">
                    <asp:Image src="Imagens/hypotheticals.jpg" ID="imgPerfil" runat="server" />
                    <asp:Label ID="lblName" runat="server" Text="guest"></asp:Label>
                </div>

                <div id="infoResenha">
                    <div id="curtidaResenha">

                        <asp:Label ID="lblNumCurtida" runat="server" Text="0"></asp:Label>
                        <asp:Label ID="Label4" runat="server" Text="curtidas"></asp:Label>

                        <asp:Label ID="lblNumResenhas" runat="server" Text="0"></asp:Label>
                        <asp:Label ID="Label6" runat="server" Text="resenhas"></asp:Label>

                    </div>
                </div>

            </div>
        </div>


        <div id="ResenhasCatalogo">
            <asp:Repeater ID="repeaterResenha" runat="server">
                <ItemTemplate>
                    <h2><%# Eval("NomeMusica") %></h2>
                    <p><strong>Autor:</strong><%# Eval("Autor") %></p>
                    <p><strong>Data:</strong><%# Eval("DataPublicacao", "{0:dd/MM/yyyy") %></p>
                    <p><%# Eval("Resenha") %></p>
                </ItemTemplate>
            </asp:Repeater>
        </div>


    </form>
</body>
</html>
