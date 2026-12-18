source /questions/_shared/linux.sh
chk "/root/lfcs-owner.txt holds the name of the owning package" <<'EOF'
[ "$(tr -d '[:space:]' < /root/lfcs-owner.txt)" = "$(dpkg -S /usr/sbin/useradd | cut -d: -f1)" ]
EOF
chk "The package is on hold" <<'EOF'
apt-mark showhold | grep -x "$(dpkg -S /usr/sbin/useradd | cut -d: -f1)" >/dev/null
EOF
