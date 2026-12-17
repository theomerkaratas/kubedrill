source /questions/_shared/exam.sh
gateway_crds
fresh_ns i-club
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: club-gateway, namespace: i-club}
spec:
  gatewayClassName: traefik
  listeners:
    - {name: http, port: 80, protocol: HTTP}
YAML
node_sh <<'SH'
d=$(mktemp -d)
openssl req -x509 -newkey rsa:2048 -nodes -keyout $d/k -out $d/c -subj /CN=club.kubedrill.localhost -days 365 2>/dev/null
kubectl -n i-club create secret tls club-tls --key $d/k --cert $d/c
rm -rf $d
SH
