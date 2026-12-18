source /questions/_shared/linux.sh
node_sh <<'EOF'
command -v visudo >/dev/null || { apt-get update -qq; DEBIAN_FRONTEND=noninteractive apt-get install -y -qq sudo >/dev/null; }
rm -f /etc/sudoers.d/lfcs-ops
getent group lfcs-ops >/dev/null || groupadd lfcs-ops
id lfcs_op >/dev/null 2>&1 || useradd -m -G lfcs-ops lfcs_op
usermod -aG lfcs-ops lfcs_op
EOF
