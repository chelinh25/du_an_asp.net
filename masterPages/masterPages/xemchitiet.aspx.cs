using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace masterPages
{
    public partial class xemchitiet : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //lấy giá trị từ trang nhapten.aspx
            String strHoTen = Request.QueryString["Ten"];
            String strNgaySinh = Request.QueryString["NgaySinh"];
            String s = "Xin chào bạn : <b>" + strHoTen + "</b><br>" + "Ngày sinh của bạn là : <b>" + strNgaySinh + "</b>";
            // in xuống trình duyệt
            Response.Write(s);
        }
    }
}