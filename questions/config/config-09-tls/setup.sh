source /questions/_shared/learn.sh
fresh_ns cf09
fresh_dir /course/cf09
on "$CONTROLPLANE" 'openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj /CN=site.example.com -keyout /course/cf09/site.key -out /course/cf09/site.crt 2>/dev/null'
