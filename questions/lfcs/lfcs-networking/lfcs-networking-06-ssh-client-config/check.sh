source /questions/_shared/linux.sh
chk "The key is an ed25519 key with the comment lfcs-lab" <<'EOF'
ssh-keygen -l -f /root/.ssh/lfcs_ed25519.pub | grep -E 'ED25519' >/dev/null
grep 'lfcs-lab' /root/.ssh/lfcs_ed25519.pub >/dev/null
EOF
chk "The private key is only readable by its owner" <<'EOF'
[ "$(stat -c %a /root/.ssh/lfcs_ed25519)" = 600 ]
EOF
chk "ssh -G lfcs-db uses 10.10.10.50, the user deploy and port 2222" <<'EOF'
ssh -G lfcs-db > /tmp/lfcs-ssh-g.txt
grep -x 'hostname 10.10.10.50' /tmp/lfcs-ssh-g.txt >/dev/null
grep -x 'user deploy' /tmp/lfcs-ssh-g.txt >/dev/null
grep -x 'port 2222' /tmp/lfcs-ssh-g.txt >/dev/null
EOF
chk "ssh -G lfcs-db uses the new key" <<'EOF'
ssh -G lfcs-db | grep -E '^identityfile (~|/root)/[.]ssh/lfcs_ed25519$' >/dev/null
EOF
