source /questions/_shared/linux.sh
node_sh <<'EOF'
apt-mark unhold passwd >/dev/null 2>&1 || true
rm -f /root/lfcs-owner.txt
EOF
