<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="detail.aspx.cs" Inherits="masterPages.detail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .item-product {
            display: flex;
            flex-direction: row; /* đảm bảo nằm ngang */
            gap: 10px;            /* dùng gap thay vì grid-gap (gap hỗ trợ cả flex và grid) */
            width: 100%;          /* cho nó giãn hết hàng nếu cần */
            height: auto;         /* tự động chiều cao theo nội dung */
            margin-bottom: 10px;  /* khoảng cách giữa các item */
            align-items: flex-start; /* căn đỉnh trên nếu hình cao hơn chữ */
        }

        .pic-product {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border: 1px solid #ccc;
        }

        .info-product {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .price {
            color: red;
            font-size: 20px;
            font-weight: bold;
            margin-top: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:DataList ID="DataList1" runat="server">
        <ItemTemplate>
            <div class="item-product">
                <asp:Image CssClass="pic-product" ID="Image1" runat="server" ImageUrl='<%# "~/img/"+Eval("hinh") %>' />
                <div class="info-product">
                    <div><%# Eval("tenhang") %></div>
                    Đơn giá:<span class="price"> <%# Eval("dongia","{0:0}") %> </span>
                    <div><%# Eval("mota") %></div>

                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
