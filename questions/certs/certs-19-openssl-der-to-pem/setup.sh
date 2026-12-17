source /questions/_shared/learn.sh
fresh_ns ct19
fresh_dir /course/ct19
on "$CONTROLPLANE" 'set -e; cd /course/ct19
openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj /CN=vendor -keyout v.key -out v.crt 2>/dev/null
openssl x509 -in v.crt -outform der -out vendor.der
rm v.crt v.key'
