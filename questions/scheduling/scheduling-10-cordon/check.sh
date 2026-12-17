source /questions/_shared/learn.sh
check "cka-worker is cordoned" [ "$(kubectl get node cka-worker -o jsonpath='{.spec.unschedulable}')" = true ]
check "Pod app is still running" is sc10 pod/app '{.status.phase}' Running
check "Pod late is Pending" is sc10 pod/late '{.status.phase}' Pending
