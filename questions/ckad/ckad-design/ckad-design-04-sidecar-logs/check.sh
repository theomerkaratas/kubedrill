source /questions/_shared/exam.sh
eq "Container app exists" ckad-sidecar-logs pod/webapp '{.spec.containers[?(@.name=="app")].image}' busybox:1.36
eq "Container shipper exists" ckad-sidecar-logs pod/webapp '{.spec.containers[?(@.name=="shipper")].image}' busybox:1.36
like "The volume is an emptyDir" ckad-sidecar-logs pod/webapp '{.spec.volumes[*].emptyDir}' '^\{'
like "Both containers mount /var/log" ckad-sidecar-logs pod/webapp '{.spec.containers[*].volumeMounts[*].mountPath}' '/var/log.*/var/log'
soon "shipper logs show the request" 'kubectl -n ckad-sidecar-logs logs webapp -c shipper | grep -q "request served"'
