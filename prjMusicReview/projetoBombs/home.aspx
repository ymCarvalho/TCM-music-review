<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="projetoBombs.home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" type="text/css" href="css/header.css">
    <link rel="stylesheet" type="text/css" href="css/home.css">


    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <header>
                <asp:Image ID="lblPerfil" runat="server" />

                <asp:Label class="lblHeader" ID="lblMusicas" runat="server" Text="VibeRate"></asp:Label>
                <asp:Label class="lblHeader" ID="lblPesquisa" runat="server" Text="⌕"></asp:Label>
            </header>


            <div id="container">

                <div id="caixaTitulo">
                    <h1>Biblioteca de musicas</h1>
                </div>

                <div id="linha"></div>



                <div id="containerMusicas">

                    <div id="caixaMusicas">
                        <asp:DataList ID="musicasInfo" runat="server">

                            <ItemTemplate>
                                <div id="info">
                                    <div id="caixaImagem">
                                        <asp:Image ID="imgFoto" runat="server" Width="200px" Height="200px" ImageUrl='<%# Bind("id_musica","~/Imagens/Img({0}).png") %>' />
                                    </div>
                                    <div id="caixaArtista">
                                        <h2><%# Eval("nome_musica") %></h2>
                                        <p><strong>Artista:</strong><%# Eval("artista") %></p>
                                    </div>
                                </div>
                            </ItemTemplate>

                        </asp:DataList>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
