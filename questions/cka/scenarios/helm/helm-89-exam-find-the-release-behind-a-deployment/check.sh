source /questions/_shared/exam.sh
eq "metrics-ui uses 1.27-alpine" hx-b deployment/metrics-ui-hello '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
eq "Its message was kept" hx-b configmap/metrics-ui-hello '{.data.message}' dashboards
run "The other release is untouched" '[ "$(helm history status-ui -n hx-a -o json | grep -o revision | wc -l)" = 1 ]'
