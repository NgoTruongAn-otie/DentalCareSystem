from flask_admin import Admin, AdminIndexView, BaseView, expose
from flask_admin.contrib.sqla import ModelView
from flask_login import current_user, logout_user
from flask import redirect, request

from dapp import app, db, dao
from dapp.models import NguoiDung, UserRole, DichVu, Thuoc, LichKham, HoaDon


class MyAdminIndexView(AdminIndexView):
    @expose('/')
    def index(self):
        return self.render('admin/index.html', stats=dao.stats_revenue_by_doctor())


admin = Admin(app=app, name="Nha Khoa PAC - Admin", index_view=MyAdminIndexView())


class AdminView(ModelView):
    def is_accessible(self) -> bool:
        return current_user.is_authenticated and current_user.vaiTro == UserRole.ADMIN


class BaseAdminView(BaseView):
    def is_accessible(self) -> bool:
        return current_user.is_authenticated and current_user.vaiTro == UserRole.ADMIN


# 1. Quản lý DANH MỤC THUỐC
class ThuocView(AdminView):
    column_list = ['id', 'tenThuoc', 'donViTinh', 'donGia', 'soLuongTon', 'hanSuDung', 'active']
    column_searchable_list = ['tenThuoc']
    column_filters = ['tenThuoc', 'donGia', 'active', 'hanSuDung']
    can_export = True
    edit_modal = True
    column_labels = {
        'tenThuoc': 'Tên thuốc',
        'donViTinh': 'Đơn vị tính',
        'donGia': 'Đơn giá',
        'soLuongTon': 'Tồn kho',
        'hanSuDung': 'Hạn sử dụng',
        'active': 'Còn sử dụng'
    }


# 2. Quản lý DANH MỤC DỊCH VỤ
class DichVuView(AdminView):
    column_list = ['id', 'tenDichVu', 'donGia', 'moTa']
    column_searchable_list = ['tenDichVu']
    edit_modal = True


# 3. Trang BÁO CÁO DOANH THU
class StatsView(BaseAdminView):
    @expose('/')
    def index(self):
        year = request.args.get('year', 2026)
        month_stats = dao.stats_revenue_by_month(year=year)
        doctor_stats = dao.stats_revenue_by_doctor()
        return self.render('admin/stats.html',
                           month_stats=month_stats,
                           doctor_stats=doctor_stats,
                           selected_year=year)


class LogoutView(BaseAdminView):
    @expose('/')
    def index(self):
        logout_user()
        return redirect('/admin')


admin.add_view(AdminView(NguoiDung, db.session, name='Người dùng'))
admin.add_view(DichVuView(DichVu, db.session, name='Dịch vụ'))
admin.add_view(ThuocView(Thuoc, db.session, name='Danh mục thuốc'))
admin.add_view(AdminView(LichKham, db.session, name='Lịch khám'))
admin.add_view(AdminView(HoaDon, db.session, name='Hóa đơn'))
admin.add_view(StatsView(name='Báo cáo doanh thu'))
admin.add_view(LogoutView(name='Đăng xuất'))