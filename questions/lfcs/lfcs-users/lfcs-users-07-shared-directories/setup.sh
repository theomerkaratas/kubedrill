source /questions/_shared/linux.sh
node_sh <<'EOF'
getent group lfcs-devs >/dev/null || groupadd lfcs-devs
rm -rf /srv/lfcs-project /srv/lfcs-drop
EOF
