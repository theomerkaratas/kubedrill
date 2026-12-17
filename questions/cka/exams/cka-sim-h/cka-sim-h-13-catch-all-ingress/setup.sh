source /questions/_shared/exam.sh
fresh_ns h-gallery
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: IngressClass
metadata: {name: h-nginx}
spec: {controller: kubedrill.io/none}
YAML
kubectl -n h-gallery create deployment gallery --image=nginx:1.27-alpine
kubectl -n h-gallery expose deployment gallery --name=gallery-svc --port=80
