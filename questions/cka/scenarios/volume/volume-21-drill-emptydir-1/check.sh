source /questions/_shared/learn.sh
t1() { kubectl -n drvoe21 get pod app -o jsonpath='{range .spec.containers[0].volumeMounts[*]}{.mountPath}{"\n"}{end}' | grep -qx "/cache" && [ -n "$(kubectl -n drvoe21 get pod app -o jsonpath='{.spec.volumes[?(@.emptyDir)].name}')" ]; }
check "An emptyDir is mounted at /cache" t1
