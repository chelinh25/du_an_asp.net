-- Bảng Loại Hàng
CREATE TABLE loaihang (
    maloai INT PRIMARY KEY,
    tenloai NVARCHAR(100)
);

-- Bảng Mặt Hàng
CREATE TABLE mathang (
    mahang INT PRIMARY KEY,
    tenhang NVARCHAR(100),
    mota NVARCHAR(255),
    dongia DECIMAL(18,2),
    maloai INT,
    hinh NVARCHAR(255),
    FOREIGN KEY (maloai) REFERENCES loaihang(maloai)
);

-- Bảng Khách Hàng
CREATE TABLE khachhang (
    tendangnhap NVARCHAR(50) PRIMARY KEY,
    matkhau NVARCHAR(50)
);

-- Bảng Đơn Hàng
CREATE TABLE donhang (
    tendangnhap NVARCHAR(50),
    mahang INT,
    soluong INT,
    PRIMARY KEY (tendangnhap, mahang),
    FOREIGN KEY (tendangnhap) REFERENCES khachhang(tendangnhap),
    FOREIGN KEY (mahang) REFERENCES mathang(mahang)
);
