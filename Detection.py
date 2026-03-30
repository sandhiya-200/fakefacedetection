import cv2
import numpy as np

face_cascade = cv2.CascadeClassifier(
    cv2.data.haarcascades + "haarcascade_frontalface_default.xml"
)


def classify_face_region(gray_region):
    laplacian_score = cv2.Laplacian(gray_region, cv2.CV_64F).var()
    contrast_score = float(np.std(gray_region))

    if laplacian_score >= 95 and contrast_score >= 45:
        return "REAL FACE", "Natural texture and stable contrast were detected.", (42, 201, 114)

    return "FAKE FACE", "Blur and uneven contrast suggest possible manipulation.", (48, 84, 255)


def analyze_frame(image):
    if image is None:
        return None, "ERROR", "Image not found.", 0

    gray = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    faces = face_cascade.detectMultiScale(gray, scaleFactor=1.2, minNeighbors=5, minSize=(60, 60))

    if len(faces) == 0:
        return image, "NO FACE", "No face detected in the selected frame.", 0

    results = []
    for (x, y, w, h) in faces:
        face_region = gray[y:y + h, x:x + w]
        result, reason, color = classify_face_region(face_region)
        results.append((result, reason))

        cv2.rectangle(image, (x, y), (x + w, y + h), color, 3)
        cv2.putText(
            image,
            result,
            (x, max(25, y - 12)),
            cv2.FONT_HERSHEY_SIMPLEX,
            0.7,
            color,
            2,
        )

    overall_result = "FAKE FACE" if any(result == "FAKE FACE" for result, _ in results) else "REAL FACE"
    overall_reason = (
        "At least one detected face showed blur or uneven contrast."
        if overall_result == "FAKE FACE"
        else "Detected face regions showed stable texture and contrast."
    )
    return image, overall_result, overall_reason, len(faces)


def detect_image(path):
    image = cv2.imread(path)
    return analyze_frame(image)
