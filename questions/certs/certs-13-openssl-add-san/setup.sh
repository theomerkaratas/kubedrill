source /questions/_shared/learn.sh
fresh_ns ct13
fresh_dir /course/ct13
on "$CONTROLPLANE" 'set -e; cd /course/ct13
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=practice-ca -keyout ca.key -out ca.crt 2>/dev/null
openssl req -new -newkey rsa:2048 -nodes -subj /CN=shop -keyout shop.key -out shop.csr 2>/dev/null'
