source /questions/_shared/constraint.sh
run "crd-name is right" '[ "$(tr -d "[:space:]" < /course/hard/17/crd-name)" = dbbackups.ops.kubedrill.io ]'
run "backup-bot can list them" 'kubectl auth can-i list dbbackups.ops.kubedrill.io -n hard-operator --as=system:serviceaccount:hard-operator:backup-bot'
run "backup-bot can watch them" 'kubectl auth can-i watch dbbackups.ops.kubedrill.io -n hard-operator --as=system:serviceaccount:hard-operator:backup-bot'
run "backup-bot can update status" 'kubectl auth can-i update dbbackups.ops.kubedrill.io --subresource=status -n hard-operator --as=system:serviceaccount:hard-operator:backup-bot'
run "backup-bot cannot create them" '! kubectl auth can-i create dbbackups.ops.kubedrill.io -n hard-operator --as=system:serviceaccount:hard-operator:backup-bot'
run "backup-bot cannot delete them" '! kubectl auth can-i delete dbbackups.ops.kubedrill.io -n hard-operator --as=system:serviceaccount:hard-operator:backup-bot'
