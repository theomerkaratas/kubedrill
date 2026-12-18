source /questions/_shared/linux.sh
chk "/etc/modules-load.d/lfcs.conf lists overlay and br_netfilter, one per line" <<'EOF'
grep -x 'overlay' /etc/modules-load.d/lfcs.conf >/dev/null
grep -x 'br_netfilter' /etc/modules-load.d/lfcs.conf >/dev/null
EOF
chk "The file has nothing else" <<'EOF'
[ "$(grep -v -E '^[[:space:]]*([#;].*)?$' /etc/modules-load.d/lfcs.conf | wc -l | tr -d ' ')" = 2 ]
EOF
