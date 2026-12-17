is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Service port is 8080" is k-reports service/reports '{.spec.ports[0].port}' 8080
check "targetPort is still 80" is k-reports service/reports '{.spec.ports[0].targetPort}' 80
check "The overlay uses a JSON patch" on "$CONTROLPLANE" 'grep -rq "op: *replace" /course/k4/overlays/live'
