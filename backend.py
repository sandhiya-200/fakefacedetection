import os
import threading

import cv2
from PyQt6.QtCore import QObject, pyqtSignal, pyqtSlot
from PyQt6.QtWidgets import QFileDialog

import auth
from Detection import analyze_frame, detect_image


class Backend(QObject):
    loginResult = pyqtSignal(bool, str)
    registerResult = pyqtSignal(bool, str)
    verifyResult = pyqtSignal(bool, str)
    resetResult = pyqtSignal(bool, str)
    detectResult = pyqtSignal(str, str, str)
    historyResult = pyqtSignal("QVariantList")
    selectedImageChanged = pyqtSignal(str, str)
    webcamResult = pyqtSignal(bool, str)
    feedbackResult = pyqtSignal(bool, str)
    currentUserChanged = pyqtSignal(str)

    def __init__(self):
        super().__init__()
        self.base_dir = os.path.dirname(os.path.abspath(__file__))
        self.selected_image = ""
        self.last_output_path = os.path.join(self.base_dir, "asserts", "last_detection.jpg")
        self.webcam_active = False
        self.webcam_window_name = "FAKE FACE DETECTION Webcam"

    @pyqtSlot(str, str)
    def login(self, username, password):
        ok, message = auth.login_user(username, password)
        if ok:
            self.currentUserChanged.emit(auth.get_current_user())
        self.loginResult.emit(ok, message)

    @pyqtSlot(str, str, str, str)
    def register(self, username, password, confirm_password, security):
        ok, message = auth.register_user(username, password, confirm_password, security)
        self.registerResult.emit(ok, message)

    @pyqtSlot(str, str)
    def verify(self, username, answer):
        ok, message = auth.verify_security(username, answer)
        self.verifyResult.emit(ok, message)

    @pyqtSlot(str, str, str)
    def reset(self, username, answer, new_password):
        ok, message = auth.reset_password(username, answer, new_password)
        self.resetResult.emit(ok, message)

    @pyqtSlot()
    def chooseImage(self):
        file_path, _ = QFileDialog.getOpenFileName(
            None,
            "Select face image",
            "",
            "Images (*.png *.jpg *.jpeg *.bmp)",
        )
        if file_path:
            self.selected_image = file_path
            self.selectedImageChanged.emit(file_path, file_path)

    @pyqtSlot()
    def detectSelectedImage(self):
        if not self.selected_image:
            self.detectResult.emit("NO IMAGE", "Please choose an image first.", "")
            return

        image, result, reason, _ = detect_image(self.selected_image)
        if image is None:
            self.detectResult.emit("ERROR", reason, "")
            return

        os.makedirs(os.path.dirname(self.last_output_path), exist_ok=True)
        cv2.imwrite(self.last_output_path, image)
        auth.add_history(self.selected_image, result, reason)
        self.detectResult.emit(result, reason, self.last_output_path)

    @pyqtSlot()
    def startWebcam(self):
        if self.webcam_active:
            self.webcamResult.emit(False, "Webcam detection is already running.")
            return

        self.webcam_active = True
        self.webcamResult.emit(True, "Webcam started. Press Esc to stop.")
        threading.Thread(target=self._run_webcam_loop, daemon=True).start()

    def _run_webcam_loop(self):
        cap = cv2.VideoCapture(0)

        if not cap.isOpened():
            self.webcam_active = False
            self.webcamResult.emit(False, "Unable to access the webcam.")
            return

        seen_faces = 0
        final_result = "NO FACE"
        final_reason = "No face detected during the webcam session."

        try:
            while True:
                ret, frame = cap.read()
                if not ret:
                    break

                annotated_frame = frame.copy()
                annotated_frame, result, reason, face_count = analyze_frame(annotated_frame)
                seen_faces = max(seen_faces, face_count)

                if face_count > 0:
                    final_result = result
                    final_reason = reason

                banner_color = (42, 201, 114) if result == "REAL FACE" else (48, 84, 255)
                if result == "NO FACE":
                    banner_color = (0, 210, 255)

                cv2.putText(
                    annotated_frame,
                    result,
                    (24, 42),
                    cv2.FONT_HERSHEY_SIMPLEX,
                    1,
                    banner_color,
                    2,
                )
                cv2.putText(
                    annotated_frame,
                    f"Faces: {face_count}",
                    (24, 78),
                    cv2.FONT_HERSHEY_SIMPLEX,
                    0.8,
                    (220, 230, 245),
                    2,
                )

                cv2.imshow(self.webcam_window_name, annotated_frame)
                key = cv2.waitKey(1) & 0xFF

                if key == 27:
                    break

                if cv2.getWindowProperty(self.webcam_window_name, cv2.WND_PROP_VISIBLE) < 1:
                    break
        finally:
            cap.release()
            cv2.destroyAllWindows()
            self.webcam_active = False

        if seen_faces > 0:
            auth.add_history("webcam_session", final_result, final_reason)
            self.webcamResult.emit(True, f"Webcam finished with result: {final_result}.")
        else:
            self.webcamResult.emit(False, "Webcam finished, but no face was detected.")

    @pyqtSlot()
    def loadHistory(self):
        data = auth.get_user_history()
        self.historyResult.emit(data)

    @pyqtSlot(int, str)
    def submitFeedback(self, rating, comment):
        ok, message = auth.add_feedback(rating, comment)
        self.feedbackResult.emit(ok, message)

    @pyqtSlot()
    def logout(self):
        ok, message = auth.logout_user()
        if ok:
            self.currentUserChanged.emit("")
        self.loginResult.emit(False, message)

    @pyqtSlot(result=str)
    def getCurrentUser(self):
        return auth.get_current_user()
