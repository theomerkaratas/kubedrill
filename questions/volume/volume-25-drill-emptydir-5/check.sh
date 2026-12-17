source /questions/_shared/learn.sh
t1() { kubectl -n drvoe25 get pod app -o jsonpath='{range .spec.containers[0].volumeMounts[*]}{.mountPath}{"\n"}{end}' | grep -qx "/opt/build" && [ -n "$(kubectl -n drvoe25 get pod app -o jsonpath='{.spec.volumes[?(@.emptyDir)].name}')" ]; }
check "An emptyDir is mounted at /opt/build" t1
