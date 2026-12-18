source /questions/_shared/linux.sh
chk "The listener on port 6443 is named in /root/lfcs-listener.txt" <<'EOF'
want=$(ss -ltnpH 'sport = :6443' | grep -o '"[^"]*"' | awk 'NR==1' | tr -d '"')
[ -n "$want" ]
[ "$(tr -d '[:space:]' < /root/lfcs-listener.txt)" = "$want" ]
EOF
chk "/root/lfcs-gateway.txt has the default gateway and interface" <<'EOF'
want=$(ip -4 route show default | awk 'NR==1{print $3, $5}')
[ -n "$want" ]
[ "$(tr -s '[:space:]' ' ' < /root/lfcs-gateway.txt | sed 's/ *$//')" = "$want" ]
EOF
