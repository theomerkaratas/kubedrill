source /questions/_shared/learn.sh
t1() { kubectl -n drvoe23 get pod app -o jsonpath='{range .spec.containers[0].volumeMounts[*]}{.mountPath}{"\n"}{end}' | grep -qx "/var/scratch" && [ -n "$(kubectl -n drvoe23 get pod app -o jsonpath='{.spec.volumes[?(@.emptyDir)].name}')" ]; }
check "An emptyDir is mounted at /var/scratch" t1
