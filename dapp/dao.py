from werkzeug.security import generate_password_hash, check_password_hash
from dapp import db
from dapp.models import NguoiDung


def get_user_by_id(user_id):
    return NguoiDung.query.get(int(user_id))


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