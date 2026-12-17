source /questions/_shared/exam.sh
fresh_ns f-docs
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: IngressClass
metadata: {name: nginx}
spec: {controller: kubedrill.io/none}
YAML
kubectl -n f-docs create service clusterip docs-site --tcp=80:80
kubectl -n f-docs create service clusterip docs-api --tcp=8080:8080
node_sh <<'SH'
d=$(mktemp -d)
openssl req -x509 -newkey rsa:2048 -nodes -keyout $d/k -out $d/c -subj /CN=docs.kubedrill.localhost -days 365 2>/dev/null
kubectl -n f-docs create secret tls docs-tls --key $d/k --cert $d/c
rm -rf $d
SH
