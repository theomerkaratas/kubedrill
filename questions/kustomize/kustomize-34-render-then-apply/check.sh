is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "rendered.yaml contains the Deployment and the Service" on "$CONTROLPLANE" 'f=/course/k34/rendered.yaml; grep -q "^kind: Deployment" $f && grep -q "^kind: Service" $f'
check "rendered.yaml is the output of the overlay (Namespace is set)" on "$CONTROLPLANE" 'grep -q "namespace: k-report-web" /course/k34/rendered.yaml'
check "Deployment report-web exists" kubectl -n k-report-web get deployment report-web
check "Service report-web exists" kubectl -n k-report-web get service report-web
