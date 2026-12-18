source /questions/_shared/linux.sh
chk "TCP port 9999 from 10.10.10.0/24 is dropped" <<'EOF'
iptables -S INPUT | grep -E -- '-s 10\.10\.10\.0/24.*--dport 9999.*-j DROP' >/dev/null
EOF
chk "TCP port 9999 from 10.10.10.5 is accepted" <<'EOF'
iptables -S INPUT | grep -E -- '-s 10\.10\.10\.5(/32)?.*--dport 9999.*-j ACCEPT' >/dev/null
EOF
chk "The accept rule comes before the drop rule" <<'EOF'
a=$(iptables -S INPUT | grep -n -E -- '-s 10\.10\.10\.5(/32)?.*--dport 9999.*-j ACCEPT' | cut -d: -f1 | sort -n | awk 'NR==1')
d=$(iptables -S INPUT | grep -n -E -- '-s 10\.10\.10\.0/24.*--dport 9999.*-j DROP' | cut -d: -f1 | sort -n | awk 'NR==1')
[ -n "$a" ] && [ -n "$d" ] && [ "$a" -lt "$d" ]
EOF
