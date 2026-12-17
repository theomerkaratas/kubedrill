source /questions/_shared/troubleshoot.sh
fresh_ns ts-search
deploy ts-search indexer <<'EOF'
          image: nginx:1.25-alpine
          env:
            - name: MODE
              valueFrom:
                configMapKeyRef:
                  name: indexer-settings
                  key: mode
EOF
