source /questions/_shared/linux.sh
chk "lfcs-spin has nice value 15" <<'EOF'
[ "$(ps -o ni= -C lfcs-spin | tr -d ' ')" = 15 ]
EOF
chk "lfcs-leak is gone" <<'EOF'
! pgrep -x lfcs-leak >/dev/null
EOF
chk "lfcs-keep still runs, with its priority unchanged" <<'EOF'
[ "$(ps -o ni= -C lfcs-keep | tr -d ' ')" = 0 ]
EOF
