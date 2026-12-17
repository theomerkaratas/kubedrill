source /questions/_shared/learn.sh
fresh_ns ct15
fresh_dir /course/ct15
on "$CONTROLPLANE" 'set -e; cd /course/ct15
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=server -keyout two.key -out server.crt 2>/dev/null
openssl genrsa -out one.key 2048 2>/dev/null
openssl genrsa -out three.key 2048 2>/dev/null'
