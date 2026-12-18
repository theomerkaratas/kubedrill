source /questions/_shared/linux.sh
chk "lfcs_ben has rwx on the directory" <<'EOF'
getfacl -p /srv/lfcs-acl/reports | grep -E '^user:lfcs_ben:rwx' >/dev/null
EOF
chk "lfcs-audit has r-x on the directory" <<'EOF'
getfacl -p /srv/lfcs-acl/reports | grep -E '^group:lfcs-audit:r-x' >/dev/null
EOF
chk "The default ACLs have the same rights" <<'EOF'
getfacl -p /srv/lfcs-acl/reports | grep -E '^default:user:lfcs_ben:rwx' >/dev/null
getfacl -p /srv/lfcs-acl/reports | grep -E '^default:group:lfcs-audit:r-x' >/dev/null
EOF
chk "A new file inherits the ACL" <<'EOF'
trap 'rm -f /srv/lfcs-acl/reports/probe.txt' EXIT
rm -f /srv/lfcs-acl/reports/probe.txt
touch /srv/lfcs-acl/reports/probe.txt
getfacl -p /srv/lfcs-acl/reports/probe.txt | grep -E '^user:lfcs_ben:' >/dev/null
EOF
