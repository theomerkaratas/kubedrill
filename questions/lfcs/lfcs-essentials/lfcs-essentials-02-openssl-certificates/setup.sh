source /questions/_shared/linux.sh
node_sh <<'EOF'
command -v openssl >/dev/null || { apt-get update -qq; DEBIAN_FRONTEND=noninteractive apt-get install -y -qq openssl >/dev/null; }
rm -rf /srv/lfcs-tls /root/lfcs-cn.txt
mkdir -p /srv/lfcs-tls
cd /srv/lfcs-tls
openssl req -x509 -newkey rsa:2048 -nodes -keyout given.key -out given.crt -days 90 -subj '/CN=legacy.lfcs.test' 2>/dev/null
EOF
