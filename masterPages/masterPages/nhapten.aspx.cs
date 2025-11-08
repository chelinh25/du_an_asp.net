using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace masterPages
{
    public partial class nhapten : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnXemChiTiet_Click(object sender, EventArgs e)
        {
            //lấy giá trị đã nhập vào các textbox
            String strHoTen = txtTen.Text;
            String strNgaySinh = txtNgaySinh.Text;
            //chuyển qua trang XemChiTiet.aspx
            Response.Redirect("xemchitiet.aspx?Ten=" + strHoTen + "&NgaySinh=" + strNgaySinh);
        }
    }
}