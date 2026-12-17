source /questions/_shared/constraint.sh
fresh_dir /course/hard/23
on "$CONTROLPLANE" 'mkdir -p /course/hard/23/certs && cd /course/hard/23/certs && for s in auth:200 billing:21 catalog:9 mail:45 search:400; do openssl req -x509 -newkey rsa:2048 -nodes -keyout /dev/null -subj "/CN=${s%:*}" -days ${s#*:} -out ${s%:*}.crt 2>/dev/null; done'
