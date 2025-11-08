<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="masterPages.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="StyleSheet1.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <asp:HyperLink ID="HyperLink1" runat="server" CssClass="logo">
                <asp:Image ID="Image1" runat="server" ImageUrl="./img/logo.jpg" />
            </asp:HyperLink>
            <nav>
                <asp:HyperLink ID="HyperLink2" runat="server">Trang chủ</asp:HyperLink>
                <asp:HyperLink ID="HyperLink3" runat="server">Dịch vụ</asp:HyperLink>
                <asp:HyperLink ID="HyperLink4" runat="server">Sản phẩm</asp:HyperLink>
                <asp:HyperLink ID="HyperLink5" runat="server">Tin tức</asp:HyperLink>
                <asp:HyperLink ID="HyperLink6" runat="server">Liên hệ</asp:HyperLink>
            </nav>
        </header>
        <div class="banner"></div>
        <section>
            <div class="sidebar">
                <asp:HyperLink ID="HyperLink7" runat="server">Đồ gia dụng</asp:HyperLink>
                <asp:HyperLink ID="HyperLink8" runat="server">Điện tử</asp:HyperLink>
                <asp:HyperLink ID="HyperLink9" runat="server">Điện lạnh</asp:HyperLink>
                <asp:HyperLink ID="HyperLink10" runat="server">Linh kiện</asp:HyperLink>
            </div>
            <div class="right">
                <div class="breadcrum">
                    <marquee>Tuần lể khuyến mãi vàng</marquee>
                </div>
                <div class="content"></div>
            </div>
        </section>
        <footer>
            Chế Linh
        </footer>
    </form>
</body>
</html>
