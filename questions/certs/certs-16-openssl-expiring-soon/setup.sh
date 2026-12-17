source /questions/_shared/learn.sh
fresh_ns ct16
fresh_dir /course/ct16
on "$CONTROLPLANE" 'set -e; cd /course/ct16
for x in web:200 api:3 db:90; do openssl req -x509 -newkey rsa:2048 -nodes -days ${x#*:} -subj /CN=${x%:*} -keyout /dev/null -out ${x%:*}.crt 2>/dev/null; done'
