source /questions/_shared/exam.sh
fresh_dir /course/certs/58
node_sh <<'SH'
cd /course/certs/58
openssl req -x509 -newkey rsa:2048 -nodes -keyout ca.key -out ca.crt -subj /CN=good-ca -days 5 2>/dev/null
openssl req -new -newkey rsa:2048 -nodes -keyout one.key -subj /CN=one 2>/dev/null | openssl x509 -req -CA ca.crt -CAkey ca.key -CAcreateserial -out one.crt -days 3 2>/dev/null
openssl req -x509 -newkey rsa:2048 -nodes -keyout two.key -out two.crt -subj /CN=two -days 3 2>/dev/null
SH
