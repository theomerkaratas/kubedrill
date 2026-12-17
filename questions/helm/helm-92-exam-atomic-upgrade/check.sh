source /questions/_shared/exam.sh
eq "Message is v2" hx-safe configmap/api-docs-hello '{.data.message}' v2
run "The flag is named" "grep -Eq -- '--atomic|--rollback-on-failure' /course/helm-92/flag"
