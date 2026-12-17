source /questions/_shared/learn.sh
fresh_dir /course/sim-a/1
cert=$(printf -- '-----BEGIN CERTIFICATE-----\nlab-certificate-of-deployer-0451\n-----END CERTIFICATE-----\n' | base64 | tr -d '\n')
put /course/sim-a/1/kubeconfig <<EOF
apiVersion: v1
kind: Config
current-context: deploy@frankfurt
clusters:
- {name: lab, cluster: {server: "https://10.20.30.40:6443"}}
contexts:
- {name: audit@frankfurt, context: {cluster: lab, user: viewer}}
- {name: deploy@frankfurt, context: {cluster: lab, user: deployer-0451}}
- {name: ops@dublin, context: {cluster: lab, user: viewer}}
users:
- {name: viewer, user: {token: not-a-real-token}}
- {name: deployer-0451, user: {client-certificate-data: $cert}}
EOF
