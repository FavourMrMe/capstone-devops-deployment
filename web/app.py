import os
import socket

import redis
from flask import Flask, jsonify

app = Flask(__name__)

cache = redis.Redis(
    host=os.getenv("REDIS_HOST", "redis"),
    port=int(os.getenv("REDIS_PORT", "6379")),
    socket_connect_timeout=2,
    socket_timeout=2,
    decode_responses=True,
)

PAGE = """<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Visitor Counter</title>
  <style>
    body {{ font-family: system-ui, sans-serif; background: #0f172a; color: #e2e8f0;
           display: grid; place-items: center; min-height: 100vh; margin: 0; }}
    .card {{ text-align: center; padding: 3rem 4rem; background: #1e293b;
            border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,.4); }}
    .count {{ font-size: 5rem; font-weight: 700; color: #38bdf8; margin: .5rem 0; }}
    small {{ color: #94a3b8; }}
  </style>
</head>
<body>
  <div class="card">
    <h1>10Alytics DevOps Capstone</h1>
    <p>You are visitor number</p>
    <div class="count">{count}</div>
    <small>Served by container: {host}</small>
  </div>
</body>
</html>
"""


@app.route("/")
def index():
    try:
        count = cache.incr("hits")
    except redis.exceptions.RedisError:
        return (
            "<h1>Service degraded</h1><p>Cannot reach the data store. Try again shortly.</p>",
            503,
        )
    return PAGE.format(count=count, host=socket.gethostname())


@app.route("/api/count")
def api_count():
    """Read the counter without incrementing it."""
    try:
        return jsonify(count=int(cache.get("hits") or 0), host=socket.gethostname())
    except redis.exceptions.RedisError:
        return jsonify(error="redis unavailable"), 503


@app.route("/health")
def health():
    """Used by Docker, Nginx checks and the CI/CD health check. Does not touch the counter."""
    try:
        cache.ping()
        return jsonify(status="ok"), 200
    except redis.exceptions.RedisError:
        return jsonify(status="degraded", reason="redis unavailable"), 503


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
