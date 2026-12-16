source /questions/_shared/netpol.sh
fresh_ns np-front name=np-front
fresh_ns np-back
fresh_ns np-guest name=np-guest
pod np-front frontend "app: frontend" 80
pod np-front toolbox "app: toolbox" 80
pod np-back backend "app: backend" 80
pod np-guest frontend "app: frontend" 80
wait_pods np-front np-back np-guest
default_deny np-back
on "$CONTROLPLANE" 'rm -rf /course/np10'
put /course/np10/policy-1.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: policy-1
  namespace: np-back
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector: {}
          podSelector:
            matchLabels:
              app: frontend
      ports:
        - protocol: TCP
          port: 80
EOF
put /course/np10/policy-2.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: policy-2
  namespace: np-back
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              name: np-front
          podSelector:
            matchLabels:
              app: frontend
      ports:
        - protocol: TCP
          port: 80
EOF
put /course/np10/policy-3.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: policy-3
  namespace: np-back
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              name: np-front
        - podSelector:
            matchLabels:
              app: frontend
      ports:
        - protocol: TCP
          port: 80
EOF
