source /questions/_shared/linux.sh
chk "/mnt/lfcs-cache is a tmpfs of 64 MiB" <<'EOF'
[ "$(findmnt -no FSTYPE /mnt/lfcs-cache)" = tmpfs ]
[ "$(df -B1 --output=size /mnt/lfcs-cache | awk 'NR==2{print $1}')" = 67108864 ]
EOF
chk "The mount point has mode 0750" <<'EOF'
[ "$(stat -c %a /mnt/lfcs-cache)" = 750 ]
EOF
chk "/etc/fstab has the line for it" <<'EOF'
grep -E '^tmpfs[[:space:]]+/mnt/lfcs-cache[[:space:]]+tmpfs[[:space:]]+[^[:space:]]*size=(64[mM]|65536[kK]|67108864)' /etc/fstab >/dev/null
EOF
