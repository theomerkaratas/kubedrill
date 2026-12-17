source /questions/_shared/exam.sh
soon "/work is writable" 'kubectl -n hx-ro exec exporter -- touch /work/x'
run "/ is not writable" '! kubectl -n hx-ro exec exporter -- touch /x'
