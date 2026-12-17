source /questions/_shared/exam.sh
run "The right Pod is named" '[ "$(tr -d "[:space:]" < /course/security-29/pod)" = sync ]'
gone "It is deleted" hx-priv pod/sync
eq "The others still exist" hx-priv pod/web '{.metadata.name}' web
