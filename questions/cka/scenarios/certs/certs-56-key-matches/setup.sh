source /questions/_shared/exam.sh
fresh_dir /course/certs/56
node_sh <<'SH'
for k in a c; do openssl genrsa -out /course/certs/56/$k.key 2048 2>/dev/null; done
openssl req -x509 -newkey rsa:2048 -nodes -keyout /course/certs/56/b.key -out /course/certs/56/site.crt -subj /CN=site -days 5 2>/dev/null
SH
