using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;

namespace masterPages
{
    public class xuly:System.Web.UI.Page
    {
        //khai báo biến toàn cục
        SqlConnection con;
        //xây dựng hàm kết nối đến DB
        private void connect()
        {
            String path = Page.Server.MapPath("App_Data");
            path += "\\QLBanHangDB.mdf";
            con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename="+path+";Integrated Security=True") ;
            con.Open();
        }
        //hàm đóng kết nối 
        private void disconnect()
        {
            //nếu kết nối đang mở thì đóng
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        // hàm lấy dữ liệu tham số truyền vào là chuỗi sql
        public DataTable getdata(string q)
        {
            DataTable dt = new DataTable();
            try {
                connect();
                SqlDataAdapter da = new SqlDataAdapter(q, con);
                da.Fill(dt);
            }
            catch { dt = null; }
            finally { disconnect(); }
            return dt;
        }
    }
}