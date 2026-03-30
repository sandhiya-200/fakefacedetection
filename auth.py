import json
import os
from datetime import datetime

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
USERS_FILE = os.path.join(BASE_DIR, "users.json")
HISTORY_FILE = os.path.join(BASE_DIR, "history.json")
RATINGS_FILE = os.path.join(BASE_DIR, "ratings.json")

current_user = None


def load_data(file_path, default):
    if not os.path.exists(file_path):
        return default

    try:
        with open(file_path, "r", encoding="utf-8") as file:
            data = json.load(file)
        return data if isinstance(data, type(default)) else default
    except (OSError, json.JSONDecodeError):
        return default


def save_data(file_path, data):
    with open(file_path, "w", encoding="utf-8") as file:
        json.dump(data, file, indent=4)


def register_user(username, password, confirm_password, security):
    users = load_data(USERS_FILE, {})

    username = username.strip()
    security = security.strip().lower()

    if not username or not password or not confirm_password or not security:
        return False, "Please fill in all registration fields."

    if username in users:
        return False, "Username already exists."

    if password != confirm_password:
        return False, "Passwords do not match."

    if len(password) < 4:
        return False, "Password must be at least 4 characters."

    users[username] = {
        "password": password,
        "security": security,
    }
    save_data(USERS_FILE, users)
    return True, "Registration successful."


def login_user(username, password):
    global current_user

    users = load_data(USERS_FILE, {})
    username = username.strip()

    if not username or not password:
        return False, "Enter your username and password."

    if username in users and users[username]["password"] == password:
        current_user = username
        return True, "Login successful."

    return False, "Invalid username or password."


def logout_user():
    global current_user
    current_user = None
    return True, "Logged out successfully."


def verify_security(username, answer):
    users = load_data(USERS_FILE, {})
    username = username.strip()
    answer = answer.strip().lower()

    if username not in users:
        return False, "User not found."

    if users[username]["security"] == answer:
        return True, "Security answer verified."

    return False, "Security answer is incorrect."


def reset_password(username, answer, new_password):
    users = load_data(USERS_FILE, {})
    username = username.strip()
    answer = answer.strip().lower()

    if username not in users:
        return False, "User not found."

    if users[username]["security"] != answer:
        return False, "Security answer is incorrect."

    if len(new_password) < 4:
        return False, "New password must be at least 4 characters."

    users[username]["password"] = new_password
    save_data(USERS_FILE, users)
    return True, "Password reset successful."


def add_history(file_name, result, reason):
    global current_user

    if current_user is None:
        return

    history = load_data(HISTORY_FILE, {})
    if current_user not in history:
        history[current_user] = []

    now = datetime.now()
    history[current_user].append(
        {
            "file": os.path.basename(file_name),
            "result": result,
            "reason": reason,
            "date": now.strftime("%Y-%m-%d"),
            "time": now.strftime("%H:%M:%S"),
        }
    )
    save_data(HISTORY_FILE, history)


def get_user_history():
    global current_user

    history = load_data(HISTORY_FILE, {})
    if current_user is None:
        return []
    return history.get(current_user, [])


def add_feedback(rating, comment):
    global current_user

    rating_value = int(rating)
    comment = comment.strip()

    if rating_value < 1 or rating_value > 5:
        return False, "Please choose a rating from 1 to 5."

    feedback = load_data(RATINGS_FILE, [])
    feedback.append(
        {
            "user": current_user or "guest",
            "rating": rating_value,
            "comment": comment,
            "date": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        }
    )
    save_data(RATINGS_FILE, feedback)
    return True, "Thanks for your feedback."


def get_current_user():
    return current_user or ""
