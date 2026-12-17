source /questions/_shared/exam.sh
D=deploy/audit-trail
P='{.spec.template.spec'
eq "1 replica" g-logging $D '{.spec.replicas}' 1
eq "writer is a regular container" g-logging $D "$P.containers[?(/course/sim-g/2.name==\"writer\")].image}" busybox:1.36
eq "shipper is a native sidecar" g-logging $D "$P.initContainers[?(/course/sim-g/2.name==\"shipper\")].restartPolicy}" Always
eq "writer mounts /var/log/audit" g-logging $D "$P.containers[?(/course/sim-g/2.name==\"writer\")].volumeMounts[0].mountPath}" /var/log/audit
eq "shipper mounts /var/log/audit" g-logging $D "$P.initContainers[?(/course/sim-g/2.name==\"shipper\")].volumeMounts[0].mountPath}" /var/log/audit
soon "shipper prints the events" 'kubectl -n g-logging logs deploy/audit-trail -c shipper | grep -q "audit event"'
