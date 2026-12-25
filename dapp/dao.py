from werkzeug.security import generate_password_hash, check_password_hash
from dapp import db
from dapp.models import NguoiDung, UserRole, DichVu, Thuoc, LichKham, PhieuDieuTri, ChiTietDieuTri, ChiTietDonThuoc, HoaDon, BacSi
from sqlalchemy import func, extract, or_
from datetime import datetime

def get_user_by_id(user_id):
    return NguoiDung.query.get(int(user_id))

def load_bac_si():
    return BacSi.query.all()

def authenticate(ten_dang_nhap, mat_khau):
    user = NguoiDung.query.filter(NguoiDung.tenDangNhap == ten_dang_nhap.strip()).first()
    if user and check_password_hash(user.matKhau, mat_khau):
        return user
    return None


def check_existing_username(ten_dang_nhap):
    return NguoiDung.query.filter(NguoiDung.tenDangNhap == ten_dang_nhap.strip()).first()


def check_existing_email(email):
    return NguoiDung.query.filter(NguoiDung.email == email.strip()).first()


def check_existing_phone(so_dien_thoai):
    return NguoiDung.query.filter(NguoiDung.soDienThoai == so_dien_thoai.strip()).first()


def add_user(ho, ten, email, so_dien_thoai, ten_dang_nhap, mat_khau):
    hashed_pw = generate_password_hash(mat_khau)

    user = NguoiDung(
        ho=ho.strip(),
        ten=ten.strip(),
        email=email.strip(),
        soDienThoai=so_dien_thoai.strip(),
        tenDangNhap=ten_dang_nhap.strip(),
        matKhau=hashed_pw
    )
    db.session.add(user)
    db.session.commit()

# --- DANH MỤC ---
def load_dich_vu():
    return DichVu.query.order_by(DichVu.id).all()

def load_thuoc_con_han():
    # Chỉ lấy thuốc đang active và chưa hết hạn sử dụng
    return Thuoc.query.filter(Thuoc.active == True, Thuoc.hanSuDung >= datetime.now()).all()


# --- THỐNG KÊ DOANH THU  ---
def stats_revenue_by_month(year=2026):
    return db.session.query(
        extract('month', HoaDon.ngayThanhToan),
        func.sum(HoaDon.tongTienDichVu),
        func.sum(HoaDon.tongTienThuoc),
        func.sum(HoaDon.tongThanhToan)
    ).join(
        PhieuDieuTri, HoaDon.phieuDieuTri_id == PhieuDieuTri.id
    ).outerjoin(
        LichKham, PhieuDieuTri.lichKham_id == LichKham.id
    ).filter(
        extract('year', HoaDon.ngayThanhToan) == year,
        or_(LichKham.id == None, LichKham.trangThai != 'Đã hủy')
    ).group_by(
        extract('month', HoaDon.ngayThanhToan)
    ).order_by(
        extract('month', HoaDon.ngayThanhToan)
    ).all()

def stats_revenue_by_doctor():
    return db.session.query(
        BacSi.id,
        NguoiDung.ho,
        NguoiDung.ten,
        func.sum(HoaDon.tongThanhToan).label('tong_doanh_thu')
    ).join(BacSi, BacSi.nguoiDung_id == NguoiDung.id)\
     .join(PhieuDieuTri, PhieuDieuTri.bacSi_id == BacSi.id)\
     .join(HoaDon, HoaDon.phieuDieuTri_id == PhieuDieuTri.id)\
     .group_by(BacSi.id, NguoiDung.ho, NguoiDung.ten).all()


def count_appointments_by_doctor_and_date(bac_si_id, ngay_kham):
    return LichKham.query.filter(
        LichKham.bacSi_id == int(bac_si_id),
        LichKham.ngayKham == ngay_kham,
        LichKham.trangThai != 'Đã hủy'
    ).count()


def check_duplicate_appointment(bac_si_id, ngay_kham, khung_gio):
    return LichKham.query.filter(
        LichKham.bacSi_id == int(bac_si_id),
        LichKham.ngayKham == ngay_kham,
        LichKham.khungGio == khung_gio,
        LichKham.trangThai != 'Đã hủy'
    ).first()


def add_appointment(ho_ten, so_dien_thoai, bac_si_id, ngay_kham, khung_gio, ly_do_kham, benh_nhan_id=None):
    lich = LichKham(
        hoTen=ho_ten.strip(),
        soDienThoai=so_dien_thoai.strip(),
        bacSi_id=int(bac_si_id),
        ngayKham=ngay_kham,
        khungGio=khung_gio,
        lyDoKham=ly_do_kham.strip(),
        trangThai='Đã đặt',
        benhNhan_id=benh_nhan_id
    )
    db.session.add(lich)
    db.session.commit()
    return lich


def search_appointments(kw=None, ngay_kham=None, bac_si_id=None, benh_nhan_id=None):
    query = LichKham.query

    if benh_nhan_id:
        query = query.filter(LichKham.benhNhan_id == benh_nhan_id)
    if kw:
        query = query.filter(
            (LichKham.soDienThoai.contains(kw.strip())) |
            (LichKham.hoTen.contains(kw.strip()))
        )
    if ngay_kham:
        query = query.filter(LichKham.ngayKham == ngay_kham)
    if bac_si_id:
        query = query.filter(LichKham.bacSi_id == int(bac_si_id))

    return query.order_by(LichKham.ngayKham.desc(), LichKham.id.desc()).all()


def cancel_appointment(lich_id):
    lich = LichKham.query.get(lich_id)
    if lich and lich.trangThai == 'Đã đặt':
        lich.trangThai = 'Đã hủy'
        db.session.commit()
        return True
    return False

def load_doctor_appointments(bac_si_id=None, ngay_kham=None):
    query = LichKham.query.filter(LichKham.trangThai != 'Đã hủy')

    if bac_si_id:
        query = query.filter(LichKham.bacSi_id == int(bac_si_id))
    if ngay_kham:
        query = query.filter(LichKham.ngayKham == ngay_kham)

    return query.order_by(LichKham.ngayKham.asc(), LichKham.khungGio.asc()).all()

def search_patient_records(kw=None):
    query = PhieuDieuTri.query.outerjoin(LichKham, PhieuDieuTri.lichKham_id == LichKham.id)

    if kw:
        kw = kw.strip()
        query = query.filter(
            (LichKham.hoTen.contains(kw)) |
            (LichKham.soDienThoai.contains(kw)) |
            (PhieuDieuTri.chanDoan.contains(kw))
        )

    return query.order_by(PhieuDieuTri.id.desc()).all()

def load_invoices(kw=None):
    query = HoaDon.query.order_by(HoaDon.id.desc())
    if kw:
        kw = kw.strip()
        if kw.isdigit():
            query = query.filter(HoaDon.id == int(kw))
    return query.all()


def confirm_appointment(lich_id):
    lich = LichKham.query.get(lich_id)
    if lich and lich.trangThai == 'Đã đặt':
        lich.trangThai = 'Đã tiếp nhận'
        db.session.commit()
        return True
    return False