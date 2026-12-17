source /questions/_shared/learn.sh
fresh_dir /course/sim-c/1
cert=$(printf -- '-----BEGIN CERTIFICATE-----\nlab-certificate-of-release-2288\n-----END CERTIFICATE-----\n' | base64 | tr -d '\n')
put /course/sim-c/1/kubeconfig <<EOF
apiVersion: v1
kind: Config
current-context: prod@lisbon
clusters:
- {name: lab, cluster: {server: "https://10.20.30.40:6443"}}
contexts:
- {name: stage@madrid, context: {cluster: lab, user: viewer}}
- {name: prod@lisbon, context: {cluster: lab, user: release-2288}}
- {name: prod@madrid, context: {cluster: lab, user: viewer}}
users:
- {name: viewer, user: {token: not-a-real-token}}
- {name: release-2288, user: {client-certificate-data: $cert}}
EOF
