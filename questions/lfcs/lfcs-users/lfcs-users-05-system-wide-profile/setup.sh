source /questions/_shared/linux.sh
node_sh <<'EOF'
rm -f /etc/profile.d/lfcs.sh
mkdir -p /opt/lfcs/bin
printf '#!/bin/sh\necho hello from lfcs\n' > /opt/lfcs/bin/lfcs-hello
chmod 755 /opt/lfcs/bin/lfcs-hello
EOF
