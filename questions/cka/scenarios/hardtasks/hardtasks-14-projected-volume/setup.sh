source /questions/_shared/constraint.sh
fresh_dir /course/hard/14
fresh_ns hard-config
kubectl -n hard-config create configmap app-settings --from-literal=settings=mode=strict --from-literal=draft=unused
kubectl -n hard-config create secret generic app-credentials --from-literal=db-password=lab-only-value --from-literal=admin-token=not-for-this-pod
