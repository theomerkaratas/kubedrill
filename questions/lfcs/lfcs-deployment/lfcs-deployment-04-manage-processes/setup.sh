source /questions/_shared/linux.sh
node_sh <<'EOF'
mkdir -p /opt/lfcs/proc
for n in spin leak keep; do
  pkill -x lfcs-$n 2>/dev/null || true
  cp /bin/sleep /opt/lfcs/proc/lfcs-$n
  setsid nohup /opt/lfcs/proc/lfcs-$n 100000 >/dev/null 2>&1 </dev/null &
done
sleep 1
EOF
