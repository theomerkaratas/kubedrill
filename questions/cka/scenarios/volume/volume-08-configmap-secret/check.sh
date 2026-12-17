source /questions/_shared/volumes.sh
file_is() { [ "$(kubectl -n vol-portal exec portal -- cat "$1")" = "$2" ]; }
kept() { kubectl -n vol-portal exec portal -- test -f /etc/nginx/nginx.conf; }
readonly_mount() { kubectl -n vol-portal get pod portal -o jsonpath='{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/creds")].readOnly}' | grep -qx true; }
check "Pod portal is running" ready vol-portal portal
check "/etc/nginx/app.conf contains the value from the ConfigMap" file_is /etc/nginx/app.conf theme=dark
check "The other files in /etc/nginx are still there" kept
check "/etc/creds/token contains the value from the Secret" file_is /etc/creds/token s3cr3t
check "/etc/creds is mounted read-only" readonly_mount
