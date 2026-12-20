from flask import render_template, request, redirect, url_for
from werkzeug.security import generate_password_hash

from dapp import app, db
from dapp.models import NguoiDung


@app.route('/')
def index():
    return render_template('index.html')

@app.route('/booking')
def booking():
    return render_template('booking.html')

@app.route('/login', methods=['GET', 'POST'])
def login_view():
    if request.method == 'POST':
        # Xử lý kiểm tra tenDangNhap, matKhau sau
        pass
    return render_template('login.html')

@app.route('/register', methods=['GET', 'POST'])
def register_view():
    err_msg = None

    if request.method == 'POST':
        ho = request.form.get('ho', '').strip()
        ten = request.form.get('ten', '').strip()
        email = request.form.get('email', '').strip()
        so_dien_thoai = request.form.get('soDienThoai', '').strip()
        ten_dang_nhap = request.form.get('tenDangNhap', '').strip()
        mat_khau = request.form.get('matKhau', '')
        xac_nhan = request.form.get('xacNhanMatKhau', '')

        if mat_khau != xac_nhan:
            err_msg = 'Mật khẩu xác nhận không khớp!'
        elif NguoiDung.query.filter_by(tenDangNhap=ten_dang_nhap).first():
            err_msg = 'Tên đăng nhập đã tồn tại!'
        elif NguoiDung.query.filter_by(email=email).first():
            err_msg = 'Email đã được sử dụng!'
        elif NguoiDung.query.filter_by(soDienThoai=so_dien_thoai).first():
            err_msg = 'Số điện thoại đã được sử dụng!'
        else:
            try:
                hashed_pw = generate_password_hash(mat_khau)
                user = NguoiDung(
                    ho=ho,
                    ten=ten,
                    email=email,
                    soDienThoai=so_dien_thoai,
                    tenDangNhap=ten_dang_nhap,
                    matKhau=hashed_pw
                )
                db.session.add(user)
                db.session.commit()

                return render_template('login.html', success_msg='Tạo tài khoản thành công! Vui lòng đăng nhập.')
            except Exception as ex:
                db.session.rollback()
                err_msg = f'Đã có lỗi xảy ra: {str(ex)}'
    return render_template('register.html', err_msg=err_msg)

if __name__ == '__main__':
    with app.app_context():
        app.run(debug=True)