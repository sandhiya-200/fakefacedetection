import os
import sys

from PyQt6.QtGui import QIcon
from PyQt6.QtQml import QQmlApplicationEngine, qmlRegisterType
from PyQt6.QtWidgets import QApplication

from backend import Backend
from preview_item import PreviewItem

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

app = QApplication(sys.argv)
app.setApplicationDisplayName("FAKE FACE DETECTION")
app.setWindowIcon(QIcon(os.path.join(BASE_DIR, "cybersecurity.ico")))

engine = QQmlApplicationEngine()
qmlRegisterType(PreviewItem, "AppPreview", 1, 0, "PreviewItem")
backend = Backend()
engine.rootContext().setContextProperty("backend", backend)
engine.load(os.path.join(BASE_DIR, "qml", "main.qml"))

if not engine.rootObjects():
    sys.exit(-1)

sys.exit(app.exec())
