source /questions/_shared/linux.sh
node_sh <<'EOF'
rm -rf /srv/lfcs-links
mkdir -p /srv/lfcs-links
echo "version 1" > /srv/lfcs-links/app-v1.conf
echo "version 2" > /srv/lfcs-links/app-v2.conf
EOF
