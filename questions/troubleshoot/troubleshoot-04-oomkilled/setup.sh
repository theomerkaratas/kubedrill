source /questions/_shared/troubleshoot.sh
fresh_ns ts-reports
deploy ts-reports renderer <<'EOF'
          image: busybox:1.36
          command: ["sh", "-c", "dd if=/dev/zero of=/dev/null bs=100M count=1 && touch /tmp/ready && sleep 1d"]
          resources:
            requests:
              memory: 16Mi
            limits:
              memory: 24Mi
          readinessProbe:
            exec:
              command: ["test", "-f", "/tmp/ready"]
            periodSeconds: 2
EOF
