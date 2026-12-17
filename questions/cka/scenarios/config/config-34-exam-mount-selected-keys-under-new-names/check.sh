source /questions/_shared/exam.sh
soon "Only main.json is visible" '[ "$(kubectl -n cx-grafana exec viewer -- ls /dash)" = main.json ]'
