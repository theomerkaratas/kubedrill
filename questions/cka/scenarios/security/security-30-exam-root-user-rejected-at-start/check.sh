source /questions/_shared/exam.sh
eq "runAsNonRoot is kept" hx-root pod/calc '{.spec.securityContext.runAsNonRoot}' true
soon "It runs as 10001" '[ "$(kubectl -n hx-root exec calc -- id -u)" = 10001 ]'
