source /questions/_shared/linux.sh
node_sh <<'EOF'
userdel -r lfcs_ana >/dev/null 2>&1 || true
userdel -r lfcs_ben >/dev/null 2>&1 || true
groupdel lfcs-devs >/dev/null 2>&1 || true
EOF
