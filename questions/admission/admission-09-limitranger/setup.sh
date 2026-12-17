source /questions/_shared/learn.sh
fresh_ns ad09
fresh_dir /course/ad09
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: LimitRange
metadata: {name: defaults, namespace: ad09}
spec:
  limits:
    - type: Container
      default: {memory: 192Mi}
      defaultRequest: {memory: 64Mi}
EOF
