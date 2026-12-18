source /questions/_shared/exam.sh
eq "The volume comes from nginx-conf" ckad-configmap-volume pod/proxy '{.spec.volumes[?(@.configMap.name=="nginx-conf")].configMap.name}' nginx-conf
soon "The Pod is running" '[ "$(kubectl -n ckad-configmap-volume get pod proxy -o jsonpath="{.status.phase}")" = Running ]'
soon "nginx answers on 8081 with the ConfigMap content" 'kubectl -n ckad-configmap-volume exec proxy -- wget -qO- 127.0.0.1:8081 | grep -q "from configmap"'
