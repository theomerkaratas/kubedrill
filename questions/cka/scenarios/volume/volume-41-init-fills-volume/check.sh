source /questions/_shared/exam.sh
soon "app sees the file" '[ "$(kubectl -n volume-41 exec boot -c app -- cat /data/state)" = ready ]'
