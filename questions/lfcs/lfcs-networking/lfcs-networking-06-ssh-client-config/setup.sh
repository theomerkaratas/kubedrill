source /questions/_shared/linux.sh
node_sh <<'EOF'
mkdir -p /root/.ssh
rm -f /root/.ssh/lfcs_ed25519 /root/.ssh/lfcs_ed25519.pub /root/.ssh/config
EOF
