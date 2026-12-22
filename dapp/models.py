import enum
from dapp import db, app
from sqlalchemy import Column, Integer, Float, String, Text, Boolean, ForeignKey, Enum, DateTime
from flask_login import UserMixin
from datetime import datetime
from sqlalchemy.orm import relationship

class UserRole(enum.Enum):
    ADMIN = 'ADMIN'
    BAC_SI = 'BAC_SI'
    NHAN_VIEN = 'NHAN_VIEN'
    BENH_NHAN = 'BENH_NHAN'


class BaseModel(db.Model):
    __abstract__ = True
    id = Column(Integer, primary_key=True, autoincrement=True)


class NguoiDung(BaseModel, UserMixin):
    ho = Column(String(50), nullable=False)
    ten = Column(String(50), nullable=False)
    soDienThoai = Column(String(15), nullable=False, unique=True)
    email = Column(String(50), nullable=False, unique=True)
    tenDangNhap = Column(String(20), nullable=False, unique=True)
    matKhau = Column(String(255), nullable=False)
    vaiTro = Column(Enum(UserRole), nullable=False, default=UserRole.BENH_NHAN)

    def __str__(self):
        return f"{self.ho} {self.ten}"

class DichVu(BaseModel):
    tenDichVu = Column(String(100), nullable=False, unique=True)
    donGia = Column(Float, nullable=False, default=0)
    moTa = Column(Text)

    def __str__(self):
        return self.tenDichVu


class Thuoc(BaseModel):
    tenThuoc = Column(String(100), nullable=False, unique=True)
    donViTinh = Column(String(30), nullable=False)  # Viên, Vỉ, Hộp...
    donGia = Column(Float, nullable=False, default=0)
    soLuongTon = Column(Integer, nullable=False, default=0)
    hanSuDung = Column(DateTime, nullable=False)
    active = Column(Boolean, default=True)  # True: Còn hạn/Đang dùng, False: Ngừng dùng

    def __str__(self):
        return self.tenThuoc


class LichKham(BaseModel):
    hoTen = Column(String(100), nullable=False)
    soDienThoai = Column(String(15), nullable=False)
    ngayKham = Column(DateTime, nullable=False)
    khungGio = Column(String(30), nullable=False)
    lyDoKham = Column(Text)
    trangThai = Column(String(30), default='Đã đặt')  # Đã đặt / Đã khám / Đã hủy
    bacSi_id = Column(Integer, ForeignKey(NguoiDung.id), nullable=False)
    benhNhan_id = Column(Integer, ForeignKey(NguoiDung.id), nullable=True)

    bacSi = relationship('NguoiDung', foreign_keys=[bacSi_id])
    benhNhan = relationship('NguoiDung', foreign_keys=[benhNhan_id])


class PhieuDieuTri(BaseModel):
    ngayLap = Column(DateTime, default=datetime.now)
    chanDoan = Column(Text, nullable=False)
    huongDieuTri = Column(Text)
    lichKham_id = Column(Integer, ForeignKey(LichKham.id), nullable=True)
    bacSi_id = Column(Integer, ForeignKey(NguoiDung.id), nullable=False)
    benhNhan_id = Column(Integer, ForeignKey(NguoiDung.id), nullable=True)

    chiTietDichVu = relationship('ChiTietDieuTri', backref='phieuDieuTri', lazy=True)
    donThuoc = relationship('DonThuoc', backref='phieuDieuTri', uselist=False)
    hoaDon = relationship('HoaDon', backref='phieuDieuTri', uselist=False)
    lichKham = relationship('LichKham', backref='phieu_dieu_tri', lazy=True)

class DonThuoc(BaseModel):
    ngayKe = Column(DateTime, default=datetime.now)
    loiDan = Column(Text)
    phieuDieuTri_id = Column(Integer, ForeignKey(PhieuDieuTri.id), nullable=False, unique=True)

    chiTietDonThuoc = relationship('ChiTietDonThuoc', backref='donThuoc', lazy=True)

class ChiTietDieuTri(BaseModel):
    phieuDieuTri_id = Column(Integer, ForeignKey(PhieuDieuTri.id), nullable=False)
    dichVu_id = Column(Integer, ForeignKey(DichVu.id), nullable=False)
    donGia = Column(Float, nullable=False)
    ghiChu = Column(String(255))

    dichVu = relationship('DichVu')


class ChiTietDonThuoc(BaseModel):
    donThuoc_id = Column(Integer, ForeignKey(DonThuoc.id), nullable=False)
    thuoc_id = Column(Integer, ForeignKey(Thuoc.id), nullable=False)
    soLuong = Column(Integer, nullable=False, default=1)
    lieuDung = Column(String(255), nullable=False)

    thuoc = relationship('Thuoc')


class HoaDon(BaseModel):
    ngayThanhToan = Column(DateTime, default=datetime.now)
    tongTienDichVu = Column(Float, default=0)
    tongTienThuoc = Column(Float, default=0)
    vat = Column(Float, default=0.1)  # VAT mặc định 10%
    tongThanhToan = Column(Float, default=0)
    phieuDieuTri_id = Column(Integer, ForeignKey(PhieuDieuTri.id), nullable=False, unique=True)

if __name__ == '__main__':
    with app.app_context():
        db.create_all()

        from werkzeug.security import generate_password_hash
        pw = generate_password_hash('123456')  # Dùng chung mật khẩu 123456 cho dễ nhớ

        users = [
            NguoiDung(ho='Phạm Ngọc Huy', ten='Phúc', soDienThoai='0383759335',
                      email='phucnek@pac.com', tenDangNhap='phucpahm', matKhau=pw, vaiTro=UserRole.ADMIN),
            NguoiDung(ho='Trần', ten='Minh Khoa', soDienThoai='0900000001',
                      email='bacsi@pac.com', tenDangNhap='bacsi1', matKhau=pw, vaiTro=UserRole.BAC_SI),
            NguoiDung(ho='Lê', ten='Thu Hà', soDienThoai='0900000002',
                      email='bacsi2@pac.com', tenDangNhap='bacsi2', matKhau=pw, vaiTro=UserRole.BAC_SI),
            NguoiDung(ho='Phạm', ten='Quốc Bảo', soDienThoai='0900000003',
                      email='bacsi3@pac.com', tenDangNhap='bacsi3', matKhau=pw, vaiTro=UserRole.BAC_SI),
            NguoiDung(ho='Ngô Trường', ten='An', soDienThoai='0256164829',
                      email='anngo210726@pac.com', tenDangNhap='otie', matKhau=pw, vaiTro=UserRole.NHAN_VIEN),
            NguoiDung(ho='Nguyễn Võ Cao', ten='Cường', soDienThoai='0896497743',
                      email='haichanbank@pac.com', tenDangNhap='cuongcao', matKhau=pw, vaiTro=UserRole.BENH_NHAN),
        ]

        for u in users:
            if not NguoiDung.query.filter_by(tenDangNhap=u.tenDangNhap).first():
                db.session.add(u)

        db.session.commit()
        print("Đã tạo xong các tài khoản test!")