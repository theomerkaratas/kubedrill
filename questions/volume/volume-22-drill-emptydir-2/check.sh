source /questions/_shared/learn.sh
t1() { kubectl -n drvoe22 get pod app -o jsonpath='{range .spec.containers[0].volumeMounts[*]}{.mountPath}{"\n"}{end}' | grep -qx "/tmp/work" && [ -n "$(kubectl -n drvoe22 get pod app -o jsonpath='{.spec.volumes[?(@.emptyDir)].name}')" ]; }
check "An emptyDir is mounted at /tmp/work" t1
