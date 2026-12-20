from flask import render_template, request, redirect, flash
from flask_login import login_user, logout_user

from dapp import app, dao, login


@app.route('/')
def index():
    return render_template('index.html')


@app.route('/booking')
def booking():
    return render_template('booking.html')


@app.route('/login')
def login_view():
    return render_template('login.html')


@app.route('/login', methods=['POST'])
def login_process():
    ten_dang_nhap = request.form.get('tenDangNhap', '').strip()
    mat_khau = request.form.get('matKhau', '')

    user = dao.authenticate(ten_dang_nhap=ten_dang_nhap, mat_khau=mat_khau)
    next_page = request.args.get('next')

    if user:
        login_user(user=user)
        return redirect(next_page) if next_page else redirect('/')
    else:
        flash('Thông tin đăng nhập không hợp lệ! Vui lòng kiểm tra lại!', 'danger')
        return redirect('/login')


@app.route('/logout')
def logout_process():
    logout_user()
    return redirect('/login')


@app.route('/register')
def register_view():
    return render_template('register.html')


@app.route('/register', methods=['POST'])
def register_process():
    ho = request.form.get('ho', '').strip()
    ten = request.form.get('ten', '').strip()
    email = request.form.get('email', '').strip()
    so_dien_thoai = request.form.get('soDienThoai', '').strip()
    ten_dang_nhap = request.form.get('tenDangNhap', '').strip()
    mat_khau = request.form.get('matKhau', '')
    xac_nhan = request.form.get('xacNhanMatKhau', '')

    if not mat_khau or not xac_nhan or mat_khau != xac_nhan:
        flash('Mật khẩu KHÔNG khớp!', 'danger')
    elif dao.check_existing_username(ten_dang_nhap=ten_dang_nhap):
        flash(f'Tên đăng nhập {ten_dang_nhap} đã tồn tại!', 'danger')
    elif dao.check_existing_email(email=email):
        flash('Email đã được sử dụng!', 'danger')
    elif dao.check_existing_phone(so_dien_thoai=so_dien_thoai):
        flash('Số điện thoại đã được sử dụng!', 'danger')
    else:
        try:
            dao.add_user(
                ho=ho,
                ten=ten,
                email=email,
                so_dien_thoai=so_dien_thoai,
                ten_dang_nhap=ten_dang_nhap,
                mat_khau=mat_khau
            )
        except Exception as ex:
            flash(f'Đăng ký tài khoản thất bại, lý do: {str(ex)}', 'danger')
        else:
            flash('Tạo tài khoản thành công! Vui lòng đăng nhập.', 'success')
            return redirect('/login')

    return redirect('/register')


@login.user_loader
def get_user(user_id):
    return dao.get_user_by_id(user_id)


if __name__ == '__main__':
    with app.app_context():
        app.run(debug=True)