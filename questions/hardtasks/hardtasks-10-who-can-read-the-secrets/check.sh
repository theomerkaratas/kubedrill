source /questions/_shared/constraint.sh
run "offender names the right ServiceAccount" '[ "$(tr -d "[:space:]" < /course/hard/10/offender)" = exporter ]'
run "exporter can no longer read Secrets" '! kubectl auth can-i get secrets -n hard-audit --as=system:serviceaccount:hard-audit:exporter'
run "exporter can still list Pods" 'kubectl auth can-i list pods -n hard-audit --as=system:serviceaccount:hard-audit:exporter'
run "web can still list Pods" 'kubectl auth can-i list pods -n hard-audit --as=system:serviceaccount:hard-audit:web'
run "worker can still list ConfigMaps" 'kubectl auth can-i list configmaps -n hard-audit --as=system:serviceaccount:hard-audit:worker'
frozen "No Role was touched" h10 roles hard-audit '{range .items[*]}{.metadata.uid} {.rules};{end}'
