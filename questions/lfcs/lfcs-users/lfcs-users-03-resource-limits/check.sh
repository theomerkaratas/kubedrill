source /questions/_shared/linux.sh
chk "lfcs_ana has a hard limit of 50 processes" <<'EOF'
grep -E '^lfcs_ana[[:space:]]+hard[[:space:]]+nproc[[:space:]]+50[[:space:]]*$' /etc/security/limits.d/90-lfcs.conf >/dev/null
EOF
chk "lfcs-devs has a soft limit of 2048 open files" <<'EOF'
grep -E '^@lfcs-devs[[:space:]]+soft[[:space:]]+nofile[[:space:]]+2048[[:space:]]*$' /etc/security/limits.d/90-lfcs.conf >/dev/null
EOF
chk "lfcs-devs has a hard limit of 4096 open files" <<'EOF'
grep -E '^@lfcs-devs[[:space:]]+hard[[:space:]]+nofile[[:space:]]+4096[[:space:]]*$' /etc/security/limits.d/90-lfcs.conf >/dev/null
EOF
