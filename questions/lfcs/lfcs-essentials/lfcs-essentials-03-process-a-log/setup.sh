source /questions/_shared/linux.sh
node_sh <<'EOF'
rm -rf /var/tmp/lfcs-logs /root/lfcs-top-ip.txt /root/lfcs-5xx.txt
mkdir -p /var/tmp/lfcs-logs
cat > /var/tmp/lfcs-logs/access.log <<'LOG'
10.0.0.5 - - [10/Dec/2026:10:00:01 +0000] "GET /index.html HTTP/1.1" 200 512
10.0.0.9 - - [10/Dec/2026:10:00:02 +0000] "GET /api/items HTTP/1.1" 200 2048
10.0.0.5 - - [10/Dec/2026:10:00:03 +0000] "POST /api/items HTTP/1.1" 500 87
10.0.0.2 - - [10/Dec/2026:10:00:04 +0000] "GET /missing HTTP/1.1" 404 153
10.0.0.5 - - [10/Dec/2026:10:00:05 +0000] "GET /index.html HTTP/1.1" 200 512
10.0.0.7 - - [10/Dec/2026:10:00:06 +0000] "GET /api/items HTTP/1.1" 502 0
10.0.0.9 - - [10/Dec/2026:10:00:07 +0000] "GET /api/items/4 HTTP/1.1" 200 733
10.0.0.5 - - [10/Dec/2026:10:00:08 +0000] "GET /login HTTP/1.1" 200 1290
10.0.0.2 - - [10/Dec/2026:10:00:09 +0000] "GET /index.html HTTP/1.1" 304 0
10.0.0.5 - - [10/Dec/2026:10:00:10 +0000] "POST /login HTTP/1.1" 503 99
10.0.0.9 - - [10/Dec/2026:10:00:11 +0000] "GET /static/app.js HTTP/1.1" 200 40211
10.0.0.7 - - [10/Dec/2026:10:00:12 +0000] "GET /index.html HTTP/1.1" 200 512
10.0.0.5 - - [10/Dec/2026:10:00:13 +0000] "GET /api/items HTTP/1.1" 200 2048
10.0.0.9 - - [10/Dec/2026:10:00:14 +0000] "DELETE /api/items/4 HTTP/1.1" 500 87
10.0.0.2 - - [10/Dec/2026:10:00:15 +0000] "GET /favicon.ico HTTP/1.1" 404 153
10.0.0.5 - - [10/Dec/2026:10:00:16 +0000] "GET /logout HTTP/1.1" 302 0
LOG
EOF
