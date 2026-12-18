source /questions/_shared/linux.sh
chk "The archive holds exactly app.conf, db.conf and web/site.conf" <<'EOF'
got=$(tar -tzf /root/lfcs-conf.tar.gz | sed 's#^\./##' | grep -v '/$' | grep -v '^$' | sort)
want=$(printf 'app.conf\ndb.conf\nweb/site.conf\n')
[ "$got" = "$want" ]
EOF
chk "The files are the originals (the archive is extractable)" <<'EOF'
tar -xzOf /root/lfcs-conf.tar.gz --wildcards '*site.conf' | grep -x s >/dev/null
EOF
