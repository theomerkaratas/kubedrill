source /questions/_shared/learn.sh
fresh_ns ct12
fresh_dir /course/ct12
on "$CONTROLPLANE" 'set -e; cd /course/ct12
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=practice-ca -keyout ca.key -out ca.crt 2>/dev/null
openssl req -new -newkey rsa:2048 -nodes -subj /CN=app -keyout app.key -out app.csr 2>/dev/null'
