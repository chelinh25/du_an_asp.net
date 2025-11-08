<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="product.aspx.cs" Inherits="masterPages.product" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .item-product{
            width: 180px;
            height: auto;
            margin: 5px;
            padding: 5px;
            border: 1px solid darkblue;
            border-radius: 10px;
        }
        .pic-product{
            width: 100%;
            height: 200px;
            margin-top: 5px;
        }
        .price{
            color: darkblue;
            font-size: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:DataList ID="DataList1" runat="server" RepeatColumns="5">
        <ItemTemplate>
            <div class="item-product">
                <asp:Label ID="Label1" runat="server" Text='<%# Eval("tenhang") %>' ></asp:Label>
                <br />
                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl='<%# "~/img/"+Eval("hinh") %>' CssClass="pic-product" CommandArgument='<%# Eval("mahang") %>' OnClick="ImageButton1_Click" />
                <br />
                Đơn giá:<span class="price"> <%# Eval("dongia","{0:0}") %> </span>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
