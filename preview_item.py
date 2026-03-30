import cv2
from PyQt6.QtCore import QRectF, Qt, pyqtSlot
from PyQt6.QtGui import QColor, QImage, QPainter
from PyQt6.QtQuick import QQuickPaintedItem


class PreviewItem(QQuickPaintedItem):
    def __init__(self, parent=None):
        super().__init__(parent)
        self._image = QImage()
        self.setRenderTarget(QQuickPaintedItem.RenderTarget.FramebufferObject)

    def _set_cv_image(self, image):
        if image is None:
            self._image = QImage()
            self.update()
            return

        rgb = cv2.cvtColor(image, cv2.COLOR_BGR2RGB)
        height, width, channels = rgb.shape
        bytes_per_line = channels * width
        self._image = QImage(
            rgb.data,
            width,
            height,
            bytes_per_line,
            QImage.Format.Format_RGB888,
        ).copy()
        self.update()

    @pyqtSlot(str)
    def loadFromPath(self, path):
        if not path:
            self._image = QImage()
            self.update()
            return

        image = cv2.imread(path)
        self._set_cv_image(image)

    @pyqtSlot()
    def clear(self):
        self._image = QImage()
        self.update()

    def paint(self, painter: QPainter):
        painter.setRenderHint(QPainter.RenderHint.SmoothPixmapTransform, True)
        target_rect = QRectF(0, 0, self.width(), self.height())
        painter.fillRect(target_rect, QColor("#182132"))

        if self._image.isNull():
            return

        scaled = self._image.scaled(
            int(self.width()),
            int(self.height()),
            Qt.AspectRatioMode.KeepAspectRatio,
            Qt.TransformationMode.SmoothTransformation,
        )

        x = (self.width() - scaled.width()) / 2
        y = (self.height() - scaled.height()) / 2
        painter.drawImage(QRectF(x, y, scaled.width(), scaled.height()), scaled)
