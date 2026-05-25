<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="CLINICADENTAL_6376115.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">

      body{
        background-color: lightblue;
    }

        .auto-style2 {
            width: 73%;
            height: 354px;
            font-size: x-large;
            margin-left: 368px;
        }
        .auto-style3 {
            width: 787px;
        }
        .auto-style4 {
            width: 759px;
        }
        .auto-style6 {
            width: 787px;
            height: 31px;
            font-size: x-large;
        }
        .auto-style7 {
            width: 74px;
            height: 31px;
        }
        .auto-style8 {
            width: 759px;
            height: 31px;
        }
        .auto-style9 {
            width: 787px;
            font-size: x-large;
            height: 48px;
        }
        .auto-style10 {
            margin-left: 369px;
            margin-bottom: 0px;
        }
        .auto-style11 {
            font-size: large;
        }
        .auto-style12 {
            width: 787px;
            height: 45px;
        }
        .auto-style13 {
            width: 74px;
            height: 45px;
        }
        .auto-style14 {
            width: 759px;
            height: 45px;
        }
        .auto-style15 {
            font-size: medium;
        }
        .auto-style16 {
            width: 74px;
            height: 48px;
        }
        .auto-style17 {
            width: 759px;
            height: 48px;
        }
        .auto-style18 {
            width: 74px;
        }
        .auto-style19 {
            position: absolute;
            top: 7px;
            left: 49px;
            width: 160px;
            height: 152px;
        }
        .auto-style20 {
            font-size: xx-large;
            margin-left: 375px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="Label1" runat="server" CssClass="auto-style20" ForeColor="Black" Height="49px" style="font-weight: 700" Text="REGISTRO DE PACIENTES - CLINICA DENTAL" ViewStateMode="Disabled" Width="1121px"></asp:Label>
        <table class="auto-style2">
            <tr>
                <td class="auto-style3"><strong>ID</strong></td>
                <td class="auto-style18">:</td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtID" runat="server" Height="24px" Width="163px" Style="background-color:#f6f2db"></asp:TextBox>
&nbsp;<asp:Button ID="btnBuscar" runat="server" OnClick="btnBuscar_Click" Text="Buscar" Style="background-color:#91dbf9"/>
                    <br />
                    <asp:Label ID="labelsito" runat="server" CssClass="auto-style15" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style9"><strong>NOMBRE</strong></td>
                <td class="auto-style16">:</td>
                <td class="auto-style17">
                    <asp:TextBox ID="txtNombre" runat="server" Height="26px" Width="172px" Style="background-color:#f6f2db"></asp:TextBox>
<asp:Image ID="Image1" runat="server"
ImageUrl="~/imagenes/diente.png" CssClass="auto-style19" />
                </td>
            </tr>
            <tr>
                <td class="auto-style12"><strong>APELLIDO</strong></td>
                <td class="auto-style13">:</td>
                <td class="auto-style14">
                    <asp:TextBox ID="txtApellido" runat="server" Height="26px" Width="171px" Style="background-color:#f6f2db"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style3"><strong>TELEFONO</strong></td>
                <td class="auto-style18">:</td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtTelefono" runat="server" Height="23px" Width="171px" Style="background-color:#f6f2db"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style3"><strong>TRATAMIENTO</strong></td>
                <td class="auto-style18">:</td>
                <td class="auto-style4">
                    <asp:DropDownList ID="DropTratamiento" runat="server" Width="176px"  Style="background-color:#f6f2db"></asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style6"><strong>DOCTOR ASIGNADO</strong></td>
                <td class="auto-style7">:</td>
                <td class="auto-style8">
                    <asp:DropDownList ID="DropDoc" runat="server" Height="23px" Width="174px" Style="background-color:#f6f2db">
                    </asp:DropDownList>
                </td>
            </tr>
        </table>
        <p>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnNuevo" runat="server" CssClass="auto-style11" OnClick="btnNuevo_Click" Text="Nuevo" Style="background-color:#91dbf9" Height="44px" Width="105px"/>
&nbsp;
            <asp:Button ID="btnGuardar" runat="server" CssClass="auto-style11" OnClick="btnGuardar_Click" Text="Guardar" Style="background-color:#91dbf9" Height="45px" Width="131px" />
&nbsp;
            <asp:Button ID="btnActualizar" runat="server" CssClass="auto-style11" OnClick="btnActualizar_Click" Text="Actualizar" Style="background-color:#91dbf9" Height="45px" Width="153px"/>
&nbsp;
            <asp:Button ID="btnEliminar" runat="server" CssClass="auto-style11" OnClick="btnEliminar_Click" Text="Eliminar" Style="background-color:#91dbf9" Height="47px" Width="130px"/>
&nbsp;
            <asp:Button ID="btnMostrar" runat="server" CssClass="auto-style11" OnClick="btnMostrar_Click" Text="Mostrar todo" Style="background-color:#91dbf9" Height="47px" Width="196px"/>
        </p>
        <p>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </p>
            <asp:GridView ID="GridView1" runat="server" CellPadding="4" CssClass="auto-style10" ForeColor="#333333" GridLines="None" Height="217px" Width="818px">
                <AlternatingRowStyle BackColor="White" />
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
    </form>
    </body>
</html>
