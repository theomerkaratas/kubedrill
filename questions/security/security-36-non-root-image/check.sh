source /questions/_shared/exam.sh
eq "runAsNonRoot is kept" security-36 pod/strict '{.spec.securityContext.runAsNonRoot}' true
soon "It runs as 10001" '[ "$(kubectl -n security-36 exec strict -- id -u)" = 10001 ]'
