source /questions/_shared/troubleshoot.sh
fresh_ns ts-ml
deploy ts-ml trainer <<'EOF'
          image: nginx:1.25-alpine
      nodeSelector:
        accelerator: gpu
EOF
