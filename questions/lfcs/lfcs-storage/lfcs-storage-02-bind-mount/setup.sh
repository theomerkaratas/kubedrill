source /questions/_shared/linux.sh
node_sh <<'EOF'
umount /srv/lfcs-share 2>/dev/null || true
sed -i '/lfcs-share/d' /etc/fstab
mkdir -p /srv/lfcs-data/shared /srv/lfcs-share
echo "release notes" > /srv/lfcs-data/shared/notes.txt
EOF
