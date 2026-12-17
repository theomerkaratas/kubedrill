source /questions/_shared/exam.sh
soon "lobby-web is ready" '[ "$(kubectl -n i-lobby get deploy lobby-web -o jsonpath="{.status.readyReplicas}")" = 1 ]'
soon "It serves on port 81" 'kubectl -n i-lobby exec deploy/lobby-web -- wget -qO- -T 3 http://127.0.0.1:81 | grep -q lobby'
