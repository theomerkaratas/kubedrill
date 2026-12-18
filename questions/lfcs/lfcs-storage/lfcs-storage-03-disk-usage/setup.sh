source /questions/_shared/linux.sh
node_sh <<'EOF'
rm -rf /var/tmp/lfcs-disk /root/lfcs-biggest.txt
mkdir -p /var/tmp/lfcs-disk/a /var/tmp/lfcs-disk/b /var/tmp/lfcs-disk/c
dd if=/dev/zero of=/var/tmp/lfcs-disk/a/cache.bin bs=1M count=12 status=none
dd if=/dev/zero of=/var/tmp/lfcs-disk/b/dump.bin bs=1M count=40 status=none
dd if=/dev/zero of=/var/tmp/lfcs-disk/c/old1.log bs=1M count=3 status=none
dd if=/dev/zero of=/var/tmp/lfcs-disk/c/old2.log bs=1M count=3 status=none
dd if=/dev/zero of=/var/tmp/lfcs-disk/a/today.log bs=1M count=1 status=none
dd if=/dev/zero of=/var/tmp/lfcs-disk/recent.log bs=1M count=2 status=none
touch -d '60 days ago' /var/tmp/lfcs-disk/c/old1.log /var/tmp/lfcs-disk/c/old2.log
touch -d '3 days ago' /var/tmp/lfcs-disk/recent.log
EOF
