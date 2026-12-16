source /questions/_shared/troubleshoot.sh
fresh_ns ts-crm
deploy ts-crm database <<'EOF'
          image: nginx:1.25-alpine
EOF
deploy ts-crm crm <<'EOF'
          image: nginx:1.25-alpine
      initContainers:
        - name: wait-for-db
          image: busybox:1.36
          command: ["sh", "-c", "until nslookup crm-db.ts-crm.svc.cluster.local.; do echo waiting for crm-db; sleep 2; done"]
EOF
