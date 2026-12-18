source /questions/_shared/linux.sh
node_sh <<'EOF'
umount /mnt/lfcs-cache 2>/dev/null || true
rm -rf /mnt/lfcs-cache
sed -i '/lfcs-cache/d' /etc/fstab
EOF
