source /questions/_shared/exam.sh
eq "The container port is named http" d-status deploy/status-page '{.spec.template.spec.containers[0].ports[?(/course/sim-d/15.containerPort==80)].name}' http
eq "The Service is a NodePort" d-status svc/status-page '{.spec.type}' NodePort
eq "It targets the port by name" d-status svc/status-page '{.spec.ports[0].targetPort}' http
eq "Node port 31815" d-status svc/status-page '{.spec.ports[0].nodePort}' 31815
soon "It answers on the node port" 'curl -sf -m 3 http://127.0.0.1:31815 | grep -qi nginx || curl -sf -m 3 "http://$(kubectl get node cka-control-plane -o jsonpath="{.status.addresses[?(/course/sim-d/15.type==\"InternalIP\")].address}"):31815" | grep -qi nginx'
