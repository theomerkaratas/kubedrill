source /questions/_shared/linux.sh
chk "/srv/lfcs-project is root:lfcs-devs with mode 2770" <<'EOF'
[ "$(stat -c '%U:%G %a' /srv/lfcs-project)" = "root:lfcs-devs 2770" ]
EOF
chk "A new file in it gets the group lfcs-devs" <<'EOF'
trap 'rm -f /srv/lfcs-project/probe.txt' EXIT
rm -f /srv/lfcs-project/probe.txt
touch /srv/lfcs-project/probe.txt
[ "$(stat -c %G /srv/lfcs-project/probe.txt)" = lfcs-devs ]
EOF
chk "/srv/lfcs-drop has mode 1777" <<'EOF'
[ "$(stat -c %a /srv/lfcs-drop)" = 1777 ]
EOF
