source /questions/_shared/exam.sh
fresh_ns g-shop
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: IngressClass
metadata: {name: nginx}
spec: {controller: kubedrill.io/none}
YAML
kubectl -n g-shop create deployment storefront --image=nginx:1.27-alpine
kubectl -n g-shop expose deployment storefront --name=storefront-svc --port=80
