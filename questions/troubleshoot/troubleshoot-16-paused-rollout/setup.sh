source /questions/_shared/troubleshoot.sh
fresh_ns ts-blog
deploy ts-blog blog <<'EOF'
          image: nginx:1.25-alpine
EOF
kubectl -n ts-blog rollout status deployment/blog --timeout=180s
kubectl -n ts-blog rollout pause deployment/blog
kubectl -n ts-blog set image deployment/blog app=nginx:1.27-alpine
