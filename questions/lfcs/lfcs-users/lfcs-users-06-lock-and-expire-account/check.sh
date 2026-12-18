source /questions/_shared/linux.sh
chk "The password of lfcs_tmp is locked" <<'EOF'
getent shadow lfcs_tmp | cut -d: -f2 | grep -E '^!' >/dev/null
EOF
chk "The account expires on 2027-06-30" <<'EOF'
[ "$(getent shadow lfcs_tmp | cut -d: -f8)" = "$(( $(date -d 2027-06-30 +%s) / 86400 ))" ]
EOF
chk "The password must be changed at the next login" <<'EOF'
[ "$(getent shadow lfcs_tmp | cut -d: -f3)" = 0 ]
EOF
