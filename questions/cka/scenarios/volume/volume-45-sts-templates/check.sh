source /questions/_shared/exam.sh
soon "Two claims are bound" '[ "$(kubectl -n volume-45 get pvc data-notes-0 data-notes-1 -o jsonpath="{.items[*].status.phase}")" = "Bound Bound" ]'
