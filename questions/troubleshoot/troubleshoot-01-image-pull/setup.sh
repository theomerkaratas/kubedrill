source /questions/_shared/troubleshoot.sh
fresh_ns ts-store
deploy ts-store catalog <<'EOF'
          image: nginx:1.25-alpne
EOF
