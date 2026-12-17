source /questions/_shared/learn.sh
gateway_crds
fresh_ns project-media
fresh_dir /course/sim-b/13
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: media-gateway, namespace: project-media}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
EOF
put /course/sim-b/13/ingress.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: media
  namespace: project-media
spec:
  rules:
    - host: media.example.test
      http:
        paths:
          - path: /video
            pathType: Prefix
            backend:
              service: {name: video, port: {number: 80}}
          - path: /audio
            pathType: Prefix
            backend:
              service: {name: audio, port: {number: 80}}
EOF
