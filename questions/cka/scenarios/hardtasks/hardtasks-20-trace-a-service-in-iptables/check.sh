source /questions/_shared/constraint.sh
run "rules.txt has the Service chain rules" 'grep -q "KUBE-SVC" /course/hard/20/rules.txt && grep -q "KUBE-SEP" /course/hard/20/rules.txt && grep -q "hard-proxy/quote" /course/hard/20/rules.txt'
run "backends.txt has exactly the two endpoints" '[ "$(tr -d "[:blank:]" < /course/hard/20/backends.txt | grep . | sort)" = "$(kubectl -n hard-proxy get pods -l app=quote -o jsonpath="{range .items[*]}{.status.podIP}:80{\"\\n\"}{end}" | sort)" ]'
