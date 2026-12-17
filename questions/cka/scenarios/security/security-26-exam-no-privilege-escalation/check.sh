source /questions/_shared/exam.sh
soon "no_new_privs is set" 'kubectl -n hx-esc exec converter -- grep -Eq "^NoNewPrivs:.*1" /proc/1/status'
