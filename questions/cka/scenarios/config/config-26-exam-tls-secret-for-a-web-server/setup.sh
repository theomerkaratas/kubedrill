source /questions/_shared/exam.sh
fresh_ns cx-web
fresh_dir /course/config-26
node_sh <<'KUBEDRILL_SETUP'
openssl req -x509 -newkey rsa:2048 -nodes -subj /CN=shop.internal -days 1 -keyout /course/config-26/tls.key -out /course/config-26/tls.crt 2>/dev/null
KUBEDRILL_SETUP
