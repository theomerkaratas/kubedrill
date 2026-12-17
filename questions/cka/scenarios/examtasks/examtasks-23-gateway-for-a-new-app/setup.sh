source /questions/_shared/exam.sh
gateway_crds
fresh_ns team-vega
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: lab}
spec: {controllerName: kubedrill.io/none}
YAML
