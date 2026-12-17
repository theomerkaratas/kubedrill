source /questions/_shared/exam.sh
soon "UID and GID" '[ "$(kubectl -n hx-id exec worker -- sh -c "id -u; id -g" | tr "\n" " ")" = "2001 3001 " ]'
like "runAsNonRoot" hx-id pod/worker '{.spec..securityContext.runAsNonRoot}' 'true'
