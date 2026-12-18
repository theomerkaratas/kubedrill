source /questions/_shared/linux.sh
chk "app-backup.conf is a hard link of app-v1.conf" <<'EOF'
cd /srv/lfcs-links
[ "$(stat -c %i app-backup.conf)" = "$(stat -c %i app-v1.conf)" ]
[ "$(stat -c %h app-v1.conf)" = 2 ]
EOF
chk "current.conf is a symbolic link with the relative target app-v2.conf" <<'EOF'
cd /srv/lfcs-links
[ -L current.conf ]
[ "$(readlink current.conf)" = app-v2.conf ]
[ "$(cat current.conf)" = "version 2" ]
EOF
