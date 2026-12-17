# ---- edit these ----
SECRET_KEY = "change-this-to-a-long-random-string"

# how many failed-looking attempts before the victim is sent to the real site
MAX_ATTEMPTS = 2

REDIRECT_URLS = {
    "fb": "https://m.facebook.com/login.php",
    "ig": "https://www.instagram.com/accounts/login/",
}

# optional: leave blank to disable
TELEGRAM_BOT_TOKEN = ""
TELEGRAM_CHAT_ID = ""