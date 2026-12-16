source /questions/_shared/troubleshoot.sh
fresh_ns ts-docs
deploy ts-docs handbook <<'EOF'
          image: nginx:1.25-alpine
          livenessProbe:
            httpGet:
              path: /
              port: 8081
            periodSeconds: 3
            failureThreshold: 2
EOF
