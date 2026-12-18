source /questions/_shared/linux.sh
node_sh <<'EOF'
mkdir -p /etc/security/limits.d
rm -f /etc/security/limits.d/90-lfcs.conf
EOF
