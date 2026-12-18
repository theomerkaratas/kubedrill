source /questions/_shared/linux.sh
node_sh <<'EOF'
command -v setfacl >/dev/null || { apt-get update -qq; DEBIAN_FRONTEND=noninteractive apt-get install -y -qq acl >/dev/null; }
getent group lfcs-audit >/dev/null || groupadd lfcs-audit
id lfcs_ben >/dev/null 2>&1 || useradd -M -s /usr/sbin/nologin lfcs_ben
rm -rf /srv/lfcs-acl
mkdir -p /srv/lfcs-acl/reports
chmod 0750 /srv/lfcs-acl/reports
EOF
