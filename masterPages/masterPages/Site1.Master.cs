using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace masterPages
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        //string connect = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\Thương Mại Điện Tử\buoi10\masterPages\masterPages\App_Data\QLBanHangDB.mdf;Integrated Security=True";
        xuly kn = new xuly();
        protected void Page_Load(object sender, EventArgs e)
        {
            //ktra load trang
            if (Page.IsPostBack) return;
            //khai báo chuỗi kết nối
            string q = "select * from loaihang";
            try
            {
                this.DataList1.DataSource = kn.getdata(q);
                this.DataList1.DataBind();
            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            string maloai = ((LinkButton)sender).CommandArgument;
            Context.Items["ml"] = maloai;
            Server.Transfer("product.aspx");
        }
    }
}