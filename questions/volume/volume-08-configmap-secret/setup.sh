source /questions/_shared/volumes.sh
fresh_ns vol-portal
kubectl -n vol-portal create configmap portal-config --from-literal=app.conf='theme=dark'
kubectl -n vol-portal create secret generic portal-creds --from-literal=token=s3cr3t
