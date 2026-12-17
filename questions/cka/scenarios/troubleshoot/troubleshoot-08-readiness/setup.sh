source /questions/_shared/troubleshoot.sh
fresh_ns ts-news
deploy ts-news feed <<'EOF'
          image: nginx:1.25-alpine
          readinessProbe:
            httpGet:
              path: /ready-check
              port: 80
            periodSeconds: 3
EOF
