source /questions/_shared/linux.sh
chk "/srv/lfcs-share is a mount point and shows notes.txt" <<'EOF'
findmnt /srv/lfcs-share >/dev/null
[ "$(cat /srv/lfcs-share/notes.txt)" = "release notes" ]
EOF
chk "The mount is a bind mount of /srv/lfcs-data/shared" <<'EOF'
[ "$(stat -c %i /srv/lfcs-share)" = "$(stat -c %i /srv/lfcs-data/shared)" ]
EOF
chk "/etc/fstab has a bind line for it" <<'EOF'
grep -E '^/srv/lfcs-data/shared[[:space:]]+/srv/lfcs-share[[:space:]]+(none|auto)[[:space:]]+[^[:space:]]*bind' /etc/fstab >/dev/null
EOF
