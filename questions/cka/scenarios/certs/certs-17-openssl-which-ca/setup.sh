source /questions/_shared/learn.sh
fresh_ns ct17
fresh_dir /course/ct17
on "$CONTROLPLANE" 'set -e; cd /course/ct17
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=company-ca -keyout ca-old.key -out ca-old.crt 2>/dev/null
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=company-ca -keyout ca-new.key -out ca-new.crt 2>/dev/null
openssl req -new -newkey rsa:2048 -nodes -subj /CN=leaf -keyout leaf.key -out leaf.csr 2>/dev/null
openssl x509 -req -in leaf.csr -CA ca-new.crt -CAkey ca-new.key -CAcreateserial -days 30 -out leaf.crt 2>/dev/null'
