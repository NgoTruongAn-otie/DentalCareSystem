import enum
from dapp import db, app
from sqlalchemy import Column, Integer, Float, String, Text, Boolean, ForeignKey, Enum, DateTime
from flask_login import UserMixin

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

if __name__ == '__main__':
    with app.app_context():
        db.create_all()