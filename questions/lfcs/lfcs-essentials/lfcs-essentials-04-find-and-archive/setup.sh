source /questions/_shared/linux.sh
node_sh <<'EOF'
rm -rf /srv/lfcs-conf /root/lfcs-conf.tar.gz
mkdir -p /srv/lfcs-conf/web /srv/lfcs-conf/old
echo a > /srv/lfcs-conf/app.conf
echo d > /srv/lfcs-conf/db.conf
echo s > /srv/lfcs-conf/web/site.conf
echo o > /srv/lfcs-conf/stale.conf
echo l > /srv/lfcs-conf/old/legacy.conf
echo r > /srv/lfcs-conf/readme.txt
touch -d '60 days ago' /srv/lfcs-conf/stale.conf
EOF
