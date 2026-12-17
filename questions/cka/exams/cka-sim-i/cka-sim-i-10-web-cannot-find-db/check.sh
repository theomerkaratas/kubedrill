source /questions/_shared/exam.sh
soon "menu-web is ready" '[ "$(kubectl -n i-bistro get deploy menu-web -o jsonpath="{.status.readyReplicas}")" = 1 ]'
like "The probe is unchanged" i-bistro deploy/menu-web '{.spec.template.spec.containers[0].readinessProbe.exec.command[*]}' 'nc -z'
eq "The database Service is unchanged" i-bistro svc/menu-db '{.spec.ports[0].port}' 3306
