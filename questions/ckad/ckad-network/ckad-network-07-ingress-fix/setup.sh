source /questions/_shared/exam.sh
fresh_ns ckad-ingress-fix
fresh_dir /course/ckad/ingress-fix
kubectl -n ckad-ingress-fix create service clusterip web --tcp=80:80
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: site
  namespace: ckad-ingress-fix
spec:
  ingressClassName: nginx
  rules:
    - host: site.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: webb
                port:
                  number: 8080
YAML
