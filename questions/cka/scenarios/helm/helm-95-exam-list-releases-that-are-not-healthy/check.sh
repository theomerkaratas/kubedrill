source /questions/_shared/exam.sh
run "failed names the right release" '[ "$(tr -d "[:space:]" < /course/helm-95/failed)" = reports ]'
run "reports is uninstalled" '! helm status reports -n hx-ops'
run "alerts is still deployed" 'helm status alerts -n hx-ops | grep -q deployed'
