source /questions/_shared/learn.sh
t1() { kubectl -n drvoe24 get pod app -o jsonpath='{range .spec.containers[0].volumeMounts[*]}{.mountPath}{"\n"}{end}' | grep -qx "/data/tmp" && [ -n "$(kubectl -n drvoe24 get pod app -o jsonpath='{.spec.volumes[?(@.emptyDir)].name}')" ]; }
check "An emptyDir is mounted at /data/tmp" t1
