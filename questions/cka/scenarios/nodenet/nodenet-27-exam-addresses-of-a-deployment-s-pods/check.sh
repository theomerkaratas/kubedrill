source /questions/_shared/exam.sh
run "All addresses, and only those" '[ "$(grep -v "^ *$" /course/nodenet-27/ips | sort)" = "$(kubectl -n yx-ips get pods -l app=relay -o jsonpath="{range .items[*]}{.status.podIP}{\"\\n\"}{end}" | sort)" ]'
