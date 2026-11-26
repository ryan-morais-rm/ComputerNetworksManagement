cat << 'EOF' > elk-lab/nginx/index.html
<!DOCTYPE html>
<html lang="pt-BR">
<head><meta charset="UTF-8"><title>Lab Redes IFPB - C2</title></head>
<body><h1>Servidor Web C2 Ativo</h1><p>Endpoints: / e /api/health</p></body>
</html>
EOF

cat << 'EOF' > elk-lab/nginx/default.conf
server {
    listen 80;
    server_name localhost;

    access_log /var/log/nginx/access.log;
    error_log  /var/log/nginx/error.log warn;

    location / {
        root /usr/share/nginx/html;
        index index.html;
        try_files $uri $uri/ =404;
    }

    location /api/ {
        proxy_pass http://127.0.0.1:5000/api/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
EOF

cat << 'EOF' > elk-lab/api/app.py
from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/api/health")
def health():
    return jsonify({"status": "ok", "service": "c2-api"}), 200

@app.route("/api/erro")
def erro():
    return jsonify({"status": "error", "detail": "Falha controlada na API"}), 500

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
EOF
