source /questions/_shared/learn.sh
fresh_ns ct14
fresh_dir /course/ct14
on "$CONTROLPLANE" 'set -e; cd /course/ct14
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=practice-ca -keyout ca.key -out ca.crt 2>/dev/null
openssl req -new -newkey rsa:2048 -nodes -subj /CN=temp -keyout temp.key -out temp.csr 2>/dev/null'
