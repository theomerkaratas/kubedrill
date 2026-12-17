source /questions/_shared/exam.sh
D=deploy/olive-app
eq "The claim is for j-olive-pv" j-olive pvc/olive-claim '{.spec.volumeName}' j-olive-pv
eq "app-data uses the claim" j-olive $D '{.spec.template.spec.volumes[?(/course/sim-j/11.name=="app-data")].persistentVolumeClaim.claimName}' olive-claim
eq "app still mounts it at /data" j-olive $D '{.spec.template.spec.containers[?(/course/sim-j/11.name=="app")].volumeMounts[0].mountPath}' /data
eq "reader mounts it at /usr/src" j-olive $D '{.spec.template.spec.containers[?(/course/sim-j/11.name=="reader")].volumeMounts[0].mountPath}' /usr/src
eq "The mount of reader is read-only" j-olive $D '{.spec.template.spec.containers[?(/course/sim-j/11.name=="reader")].volumeMounts[0].readOnly}' true
soon "The Pod is running" '[ "$(kubectl -n j-olive get deploy olive-app -o jsonpath="{.status.readyReplicas}")" = 1 ]'
