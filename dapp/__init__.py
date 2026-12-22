from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager

app = Flask(__name__)
app.config["SQLALCHEMY_DATABASE_URI"] = "mysql+pymysql://root:root@localhost/dentaldb?charset=utf8mb4"
app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = True

db = SQLAlchemy(app=app)

app.secret_key = 'nhakhoapac@123'
login = LoginManager(app=app)

login.login_view = 'login_view'
login.login_message = 'Vui lòng đăng nhập để sử dụng chức năng này!'
login.login_message_category = 'warning'