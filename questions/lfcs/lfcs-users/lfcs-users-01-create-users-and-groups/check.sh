source /questions/_shared/linux.sh
chk "The group lfcs-devs has GID 3000" <<'EOF'
[ "$(getent group lfcs-devs | cut -d: -f3)" = 3000 ]
EOF
chk "lfcs_ana is set up as asked, with a home directory" <<'EOF'
[ "$(getent passwd lfcs_ana)" = "lfcs_ana:x:3001:3000:Ana Dev:/home/lfcs_ana:/bin/bash" ]
[ -d /home/lfcs_ana ]
EOF
chk "The password of lfcs_ana expires after 90 days" <<'EOF'
[ "$(getent shadow lfcs_ana | cut -d: -f5)" = 90 ]
EOF
chk "lfcs_ben has UID 3002, the group lfcs-devs and no login shell" <<'EOF'
getent passwd lfcs_ben | grep -E '^lfcs_ben:x:3002:3000:[^:]*:[^:]*:/usr/sbin/nologin$' >/dev/null
EOF
