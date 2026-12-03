from flask import Flask

app = Flask(__name__)


@app.get("/")
def home():
    return "Hello from Flask behind Nginx.\n"


@app.get("/health")
def health():
    return {"status": "ok", "service": "flask"}
