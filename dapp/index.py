from flask import render_template, request, redirect, flash
from flask_login import login_user, logout_user, login_required, current_user
from dapp import app, dao, login, db
from dapp.models import PhieuDieuTri, ChiTietDieuTri, DonThuoc, ChiTietDonThuoc, HoaDon, DichVu, Thuoc, LichKham
from datetime import datetime

@app.route('/')
def index():
    return render_template('index.html')


@app.route('/booking', methods=['GET', 'POST'])
@login_required
def booking():
    if request.method == 'POST':
        ho_ten = request.form.get('hoTen', '').strip()
        so_dien_thoai = request.form.get('soDienThoai', '').strip()
        bac_si_id = request.form.get('maBS')
        ngay_kham_str = request.form.get('ngayKham')
        khung_gio = request.form.get('khungGio')
        ly_do_kham = request.form.get('lyDoKham', '').strip()

        if not ngay_kham_str or not khung_gio:
            flash('Đã qua khung giờ khám trong ngày hôm nay!', 'danger')
            return redirect('/booking')

        ngay_kham = datetime.strptime(ngay_kham_str, '%Y-%m-%d')

        now = datetime.now()

        if ngay_kham.date() < now.date():
            flash('Không thể đặt lịch cho ngày trong quá khứ!', 'danger')
            return redirect('/booking')

        if ngay_kham.date() == now.date():
            gio_bat_dau_str = khung_gio.split('-')[0].strip()
            gio_bat_dau = datetime.strptime(gio_bat_dau_str, '%H:%M').time()
            if gio_bat_dau <= now.time():
                flash('Khung giờ này đã qua! Vui lòng chọn khung giờ khác hoặc ngày khác.', 'danger')
                return redirect('/booking')

        if dao.check_duplicate_appointment(bac_si_id, ngay_kham, khung_gio):
            flash('Khung giờ này của bác sĩ đã có người đặt! Vui lòng chọn giờ khác.', 'danger')
            return redirect('/booking')

        if dao.count_appointments_by_doctor_and_date(bac_si_id, ngay_kham) >= 5:
            flash('Bác sĩ đã kín lịch (tối đa 5 lịch khám/ngày)! Vui lòng chọn ngày hoặc bác sĩ khác.', 'danger')
            return redirect('/booking')

        benh_nhan_id = current_user.id if current_user.is_authenticated else None
        dao.add_appointment(ho_ten, so_dien_thoai, bac_si_id, ngay_kham, khung_gio, ly_do_kham, benh_nhan_id)
        flash('Đặt lịch khám thành công!', 'success')
        return redirect('/appointments')

    bac_si_list = dao.load_bac_si()
    return render_template('booking.html', bac_si_list=bac_si_list)


@app.route('/appointments')
@login_required
def appointments():
    kw = request.args.get('kw', '').strip()
    ngay_str = request.args.get('ngayKham', '').strip()
    ngay_kham = datetime.strptime(ngay_str, '%Y-%m-%d') if ngay_str else None

    if current_user.is_authenticated and current_user.vaiTro.name == 'BENH_NHAN':
        ds_lich = dao.search_appointments(kw=kw, ngay_kham=ngay_kham, benh_nhan_id=current_user.id)
    else:
        ds_lich = dao.search_appointments(kw=kw, ngay_kham=ngay_kham)

    return render_template('appointments.html', ds_lich=ds_lich)

@app.route('/doctor/appointments')
@login_required
def doctor_appointments():
    if current_user.vaiTro.name not in ['BAC_SI', 'ADMIN']:
        flash('Bạn không có quyền truy cập trang này!', 'danger')
        return redirect('/')

    ngay_str = request.args.get('ngayKham', '').strip()
    if ngay_str:
        ngay_kham = datetime.strptime(ngay_str, '%Y-%m-%d').date()
    else:
        ngay_kham = datetime.today().date()

    if current_user.vaiTro.name == 'ADMIN':
        ds_lich = dao.load_doctor_appointments(ngay_kham=ngay_kham)
    elif current_user.bacSi:
        ds_lich = dao.load_doctor_appointments(current_user.bacSi.id, ngay_kham)
    else:
        ds_lich = []

    return render_template('doctor_appointments.html', ds_lich=ds_lich, ngay_chon=ngay_kham.strftime('%Y-%m-%d'))

@app.route('/doctor/patients')
@login_required
def doctor_patients():
    if current_user.vaiTro.name not in ['BAC_SI', 'ADMIN']:
        flash('Bạn không có quyền truy cập trang này!', 'danger')
        return redirect('/')

    kw = request.args.get('kw', '').strip()
    ds_ho_so = dao.search_patient_records(kw=kw)
    return render_template('doctor_patients.html', ds_ho_so=ds_ho_so, kw=kw)

@app.route('/appointments/cancel/<int:lich_id>', methods=['POST'])
@login_required
def cancel_appointment_view(lich_id):
    if dao.cancel_appointment(lich_id):
        flash('Đã hủy lịch khám thành công!', 'success')
    else:
        flash('Không thể hủy lịch khám này!', 'danger')
    return redirect('/appointments')


@app.route('/login')
def login_view():
    return render_template('login.html')


@app.route('/login', methods=['POST'])
def login_process():
    ten_dang_nhap = request.form.get('tenDangNhap', '').strip()
    mat_khau = request.form.get('matKhau', '')

    user = dao.authenticate(ten_dang_nhap=ten_dang_nhap, mat_khau=mat_khau)

    if user:
        login_user(user=user)
        return redirect('/')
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
    elif email and dao.check_existing_email(email=email):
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


@app.route('/treatment', methods=['GET', 'POST'])
@login_required
def treatment():
    if current_user.vaiTro.name not in ['BAC_SI', 'ADMIN']:
        flash('Bạn không có quyền truy cập trang này!', 'danger')
        return redirect('/')

    if request.method == 'POST':
        lich_id = request.form.get('lich_id', '').strip()
        chan_doan = request.form.get('chanDoan', '').strip()
        huong_dieu_tri = request.form.get('huongDieuTri', '').strip()
        dich_vu_ids = request.form.getlist('dichVu_id')
        thuoc_ids = request.form.getlist('thuoc_id')
        so_luongs = request.form.getlist('soLuong')
        lieu_dungs = request.form.getlist('lieuDung')

        if not lich_id:
            flash('Vui lòng chọn lịch khám của bệnh nhân trước khi lập phiếu điều trị!', 'danger')
            return redirect('/doctor/appointments')

        lich = LichKham.query.get(int(lich_id))
        if not lich:
            flash('Lịch khám không tồn tại!', 'danger')
            return redirect('/doctor/appointments')

        if not chan_doan or not dich_vu_ids:
            flash('Vui lòng nhập chẩn đoán và chọn ít nhất 1 dịch vụ!', 'danger')
            return redirect(f'/treatment?lich_id={lich_id}')
        
        benh_nhan_id = None
        if lich_id:
            lich = LichKham.query.get(lich_id)
            if lich:
                benh_nhan_id = lich.benhNhan_id

        phieu = PhieuDieuTri(
            chanDoan=chan_doan,
            huongDieuTri=huong_dieu_tri,
            bacSi_id=current_user.bacSi.id,
            lichKham_id=lich_id,
            benhNhan_id=benh_nhan_id
        )
        db.session.add(phieu)
        db.session.flush()

        tong_dv = 0
        for dv_id in dich_vu_ids:
            dv = DichVu.query.get(int(dv_id))
            if dv:
                tong_dv += dv.donGia
                db.session.add(ChiTietDieuTri(
                    phieuDieuTri_id=phieu.id,
                    dichVu_id=dv.id,
                    donGia=dv.donGia
                ))

        tong_thuoc = 0
        valid_thuoc = [(t_id, i) for i, t_id in enumerate(thuoc_ids) if t_id]
        if valid_thuoc:
            don_thuoc = DonThuoc(phieuDieuTri_id=phieu.id)
            db.session.add(don_thuoc)
            db.session.flush()

            for t_id, i in valid_thuoc:
                thuoc = Thuoc.query.get(int(t_id))
                sl = int(so_luongs[i]) if so_luongs[i] else 1
                if thuoc:
                    tong_thuoc += thuoc.donGia * sl
                    db.session.add(ChiTietDonThuoc(
                        donThuoc_id=don_thuoc.id,
                        thuoc_id=thuoc.id,
                        soLuong=sl,
                        lieuDung=lieu_dungs[i] if i < len(lieu_dungs) else ''
                    ))

        tong_thanh_toan = (tong_dv + tong_thuoc) * 1.1
        db.session.add(HoaDon(
            phieuDieuTri_id=phieu.id,
            tongTienDichVu=tong_dv,
            tongTienThuoc=tong_thuoc,
            vat=0.1,
            tongThanhToan=tong_thanh_toan
        ))

        lich.trangThai = 'Đã khám'

        db.session.commit()
        flash(f'Lập phiếu thành công! Tổng hóa đơn (gồm 10% VAT): {tong_thanh_toan:,.0f} VNĐ', 'success')
        return redirect('/doctor/appointments')

    lich_id_param = request.args.get('lich_id', '').strip()
    lich_chon = LichKham.query.get(int(lich_id_param)) if lich_id_param else None

    ds_lich = []
    if current_user.bacSi:
        ds_lich = LichKham.query.filter(
            LichKham.bacSi_id == current_user.bacSi.id,
            LichKham.trangThai.in_(['Đã đặt', 'Đã tiếp nhận'])
        ).order_by(LichKham.ngayKham.asc(), LichKham.khungGio.asc()).all()
    return render_template('treatment.html',
                           dich_vu_list=dao.load_dich_vu(),
                           thuoc_list=dao.load_thuoc_con_han(),
                           ds_lich=ds_lich,
                           lich_chon=lich_chon)


@app.route('/staff/appointments')
@login_required
def staff_appointments():
    if current_user.vaiTro.name not in ['NHAN_VIEN', 'ADMIN']:
        flash('Bạn không có quyền truy cập trang này!', 'danger')
        return redirect('/')

    kw = request.args.get('kw', '').strip()
    ngay_str = request.args.get('ngayKham', '').strip()
    ngay_kham = datetime.strptime(ngay_str, '%Y-%m-%d') if ngay_str else None
    ds_lich = dao.search_appointments(kw=kw, ngay_kham=ngay_kham)
    return render_template('staff_appointments.html', ds_lich=ds_lich, kw=kw)


@app.route('/staff/appointments/confirm/<int:lich_id>', methods=['POST'])
@login_required
def confirm_appointment_view(lich_id):
    if current_user.vaiTro.name not in ['NHAN_VIEN', 'ADMIN']:
        flash('Bạn không có quyền thực hiện thao tác này!', 'danger')
        return redirect('/')

    if dao.confirm_appointment(lich_id):
        flash('Đã tiếp nhận bệnh nhân thành công!', 'success')
    else:
        flash('Không thể tiếp nhận lịch khám này!', 'danger')
    return redirect('/staff/appointments')


@app.route('/staff/invoices')
@login_required
def staff_invoices():
    if current_user.vaiTro.name not in ['NHAN_VIEN', 'ADMIN']:
        flash('Bạn không có quyền truy cập trang này!', 'danger')
        return redirect('/')

    kw = request.args.get('kw', '').strip()
    ds_hoa_don = dao.load_invoices(kw=kw)
    return render_template('staff_invoices.html', ds_hoa_don=ds_hoa_don, kw=kw)

if __name__ == '__main__':
    with app.app_context():
        from dapp import admin
        app.run(debug=True, port=5001)