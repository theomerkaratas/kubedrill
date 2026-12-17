source /questions/_shared/exam.sh
S=svc/unit-svc
eq "It is a ClusterIP Service" j-prism $S '{.spec.type}' ClusterIP
eq "Port 8080" j-prism $S '{.spec.ports[0].port}' 8080
eq "targetPort 80" j-prism $S '{.spec.ports[0].targetPort}' 80
soon "It selects exactly unit-31 and unit-33" '[ "$(kubectl -n j-prism get endpointslices -l kubernetes.io/service-name=unit-svc -o jsonpath="{range .items[*].endpoints[*]}{.targetRef.name}{\"\\n\"}{end}" | sort | xargs)" = "unit-31 unit-33" ]'
run "pod-ips lists all Pods, sorted by IP" 'got=$(awk "NF{print \$1, \$2}" /course/sim-j/3/pod-ips); rows=$(kubectl -n j-prism get pods --no-headers -o custom-columns=N:.metadata.name,I:.status.podIP | awk "{print \$1, \$2}"); a=$(echo "POD_NAME IP_ADDR"; sort -k2,2V <<<"$rows"); b=$(echo "POD_NAME IP_ADDR"; sort -k2,2 <<<"$rows"); [ "$got" = "$a" ] || [ "$got" = "$b" ]'
