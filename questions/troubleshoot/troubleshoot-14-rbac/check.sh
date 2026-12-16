source /questions/_shared/troubleshoot.sh
can() { [ "$(kubectl auth can-i "$1" "$2" -n ts-audit --as=system:serviceaccount:ts-audit:reporter 2>/dev/null)" = "$3" ]; }
check "reporter can list Pods" can list pods yes
check "reporter can still get Pods" can get pods yes
check "reporter cannot delete Pods" can delete pods no
check "reporter cannot read Secrets" can get secrets no
