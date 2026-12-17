source /questions/_shared/troubleshoot.sh
fresh_ns ts-mail
deploy ts-mail mailer <<'EOF'
          image: busybox:1.36
          command: ["sh", "-c", "touch /tmp/ready; slep 1d"]
          readinessProbe:
            exec:
              command: ["test", "-f", "/tmp/ready"]
            periodSeconds: 2
EOF
