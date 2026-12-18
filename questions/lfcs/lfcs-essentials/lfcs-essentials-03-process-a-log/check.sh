source /questions/_shared/linux.sh
chk "/root/lfcs-top-ip.txt has the busiest client" <<'EOF'
want=$(awk '{print $1}' /var/tmp/lfcs-logs/access.log | sort | uniq -c | sort -rn | awk 'NR==1{print $2}')
[ "$want" = 10.0.0.5 ]
[ "$(tr -d '[:space:]' < /root/lfcs-top-ip.txt)" = "$want" ]
EOF
chk "/root/lfcs-5xx.txt has the number of 5xx responses" <<'EOF'
want=$(awk '$9 ~ /^5/' /var/tmp/lfcs-logs/access.log | wc -l | tr -d ' ')
[ "$want" = 4 ]
[ "$(tr -d '[:space:]' < /root/lfcs-5xx.txt)" = "$want" ]
EOF
