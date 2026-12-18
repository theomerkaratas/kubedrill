source /questions/_shared/linux.sh
chk "db.lfcs.test is 10.10.10.50" <<'EOF'
[ "$(getent hosts db.lfcs.test | cut -d' ' -f1)" = 10.10.10.50 ]
EOF
chk "The short name db is 10.10.10.50" <<'EOF'
[ "$(getent hosts db | cut -d' ' -f1)" = 10.10.10.50 ]
EOF
chk "cache.lfcs.test is 10.10.10.60" <<'EOF'
[ "$(getent hosts cache.lfcs.test | cut -d' ' -f1)" = 10.10.10.60 ]
EOF
