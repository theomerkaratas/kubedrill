source /questions/_shared/troubleshoot.sh
fresh_ns ts-video
deploy ts-video encoder <<'EOF'
          image: nginx:1.25-alpine
          resources:
            requests:
              cpu: "400"
EOF
