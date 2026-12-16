source /questions/_shared/troubleshoot.sh
fresh_ns ts-pay
kubectl -n ts-pay create secret generic gateway-creds --from-literal=api-key=pk_live_demo
deploy ts-pay gateway <<'EOF'
          image: nginx:1.25-alpine
          env:
            - name: API_KEY
              valueFrom:
                secretKeyRef:
                  name: gateway-creds
                  key: apikey
EOF
