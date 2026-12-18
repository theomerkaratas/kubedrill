source /questions/_shared/linux.sh
node_sh <<'EOF'
userdel -r lfcs_tmp >/dev/null 2>&1 || true
useradd -m lfcs_tmp
echo 'lfcs_tmp:Pw-12345-lfcs' | chpasswd
EOF
