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
    public partial class product : System.Web.UI.Page
    {
        xuly kn = new xuly();
        protected void Page_Load(object sender, EventArgs e)
        {
            //ktra load trang
            if (Page.IsPostBack) return;
            //khai báo chuỗi kết nối
            string q;
            if(Context.Items["ml"]==null)
            {
                q = "select * from mathang";
            }
            else
            {
                string maloai = Context.Items["ml"].ToString();
                q = "select * from mathang where maloai='"+maloai+"'";
            }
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

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            Context.Items["mh"] = ((ImageButton)sender).CommandArgument;
            Server.Transfer("detail.aspx");
        }
    }
}