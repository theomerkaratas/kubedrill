source /questions/_shared/troubleshoot.sh
fresh_ns ts-api
fresh_ns ts-web
deploy ts-api prices <<'EOF'
          image: nginx:1.25-alpine
EOF
kubectl -n ts-api expose deployment prices --port=80
deploy ts-web shopfront <<'EOF'
          image: busybox:1.36
          command: ["sleep", "1d"]
          env:
            - name: PRICES_URL
              value: http://prices
          readinessProbe:
            exec:
              command: ["sh", "-c", "wget -q -O /dev/null -T 2 $PRICES_URL"]
            periodSeconds: 3
            timeoutSeconds: 4
EOF
