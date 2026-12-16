is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

secret() { kubectl -n k-mail get deployment mailer -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].secretRef.name}'; }
hashed() { local s; s=$(secret) && [[ $s == mail-creds-* ]] && kubectl -n k-mail get secret "$s"; }
check "The Deployment uses a generated Secret with a hash suffix" hashed
keys() { local s; s=$(secret) && is k-mail "secret/$s" '{.data.SMTP_USER}' "$(printf mailer | base64)" && is k-mail "secret/$s" '{.data.SMTP_PASSWORD}' "$(printf correct-horse | base64)"; }
check "Each line of the env file is a key of the Secret" keys
check "The Pod is running" kubectl -n k-mail rollout status deployment/mailer --timeout=60s
