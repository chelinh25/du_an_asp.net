<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="nhapten.aspx.cs" Inherits="masterPages.nhapten" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Minh Họa Requesr - response</h1>
        <table>
            <tr>
                <td>Nhập tên</td>
                <td>
                    <asp:TextBox ID="txtTen" runat="server"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td>Ngày sinh</td>
                <td>
                    <asp:TextBox ID="txtNgaySinh" runat="server"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td colspan ="2">
                    <asp:Button ID="btnXemChiTiet" runat="server" Text="Xem chi tiết" OnClick="btnXemChiTiet_Click" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
