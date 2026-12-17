source /questions/_shared/exam.sh
soon "ENDPOINT is expanded" '[ "$(kubectl -n config-44 exec url -- printenv ENDPOINT)" = "https://billing.internal:8443" ]'
