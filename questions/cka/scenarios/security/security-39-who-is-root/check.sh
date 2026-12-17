source /questions/_shared/exam.sh
run "It is elm" '[ "$(xargs < /course/security/39/pod.txt)" = elm ]'
