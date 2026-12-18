source /questions/_shared/linux.sh
chk "A login shell has LFCS_ENV=prod" <<'EOF'
[ "$(env -i HOME=/root PATH=/usr/bin:/bin bash -lc 'echo $LFCS_ENV')" = prod ]
EOF
chk "A login shell finds lfcs-hello in /opt/lfcs/bin" <<'EOF'
[ "$(env -i HOME=/root PATH=/usr/bin:/bin bash -lc 'command -v lfcs-hello')" = /opt/lfcs/bin/lfcs-hello ]
EOF
chk "/opt/lfcs/bin is at the front of PATH" <<'EOF'
env -i HOME=/root PATH=/usr/bin:/bin bash -lc 'echo $PATH' | grep -E '^/opt/lfcs/bin:' >/dev/null
EOF
