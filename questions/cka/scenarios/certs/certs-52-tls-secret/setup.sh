source /questions/_shared/exam.sh
fresh_ns certs-52
fresh_dir /course/certs/52
node_sh <<'SH'
openssl req -x509 -newkey rsa:2048 -nodes -keyout /course/certs/52/key.pem -out /course/certs/52/cert.pem -subj /CN=portal -days 5 2>/dev/null
SH
