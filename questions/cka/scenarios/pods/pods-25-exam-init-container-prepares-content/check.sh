source /questions/_shared/exam.sh
soon "nginx serves the generated page" 'kubectl -n ox-init exec page -c web -- wget -qO- http://127.0.0.1 | grep -q built-by-init'
