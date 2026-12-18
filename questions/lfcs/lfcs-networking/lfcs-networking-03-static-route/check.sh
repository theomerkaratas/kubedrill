source /questions/_shared/linux.sh
chk "10.99.0.0/24 is routed through 10.88.0.2" <<'EOF'
ip route show 10.99.0.0/24 | grep 'via 10.88.0.2' >/dev/null
EOF
chk "The kernel reaches 10.99.0.5 through lfcs-a" <<'EOF'
ip route get 10.99.0.5 | grep 'dev lfcs-a' >/dev/null
EOF
chk "/root/lfcs-route-dev.txt says lfcs-a" <<'EOF'
[ "$(tr -d '[:space:]' < /root/lfcs-route-dev.txt)" = lfcs-a ]
EOF
