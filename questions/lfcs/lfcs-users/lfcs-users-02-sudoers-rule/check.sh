source /questions/_shared/linux.sh
chk "/etc/sudoers.d/lfcs-ops exists, has mode 0440 and is valid" <<'EOF'
[ "$(stat -c %a /etc/sudoers.d/lfcs-ops)" = 440 ]
visudo -cf /etc/sudoers.d/lfcs-ops
EOF
chk "lfcs_op may restart lfcs-api without a password" <<'EOF'
sudo -l -U lfcs_op | grep -E 'NOPASSWD: /usr/bin/systemctl restart lfcs-api' >/dev/null
EOF
chk "lfcs_op may not run anything else" <<'EOF'
! sudo -l -U lfcs_op | grep -E '\) (NOPASSWD: )?ALL$' >/dev/null
EOF
