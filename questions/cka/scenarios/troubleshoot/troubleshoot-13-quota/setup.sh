source /questions/_shared/troubleshoot.sh
fresh_ns ts-chat
kubectl -n ts-chat create quota team-quota --hard=pods=2
REPLICAS=4 deploy ts-chat bot <<'EOF'
          image: nginx:1.25-alpine
EOF
