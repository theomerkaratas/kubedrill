source /questions/_shared/learn.sh
fresh_dir /course/sim-b/1
cert=$(printf -- '-----BEGIN CERTIFICATE-----\nlab-certificate-of-auditor-7730\n-----END CERTIFICATE-----\n' | base64 | tr -d '\n')
put /course/sim-b/1/kubeconfig <<EOF
apiVersion: v1
kind: Config
current-context: admin@tallinn
clusters:
- {name: lab, cluster: {server: "https://10.20.30.40:6443"}}
contexts:
- {name: read@oslo, context: {cluster: lab, user: viewer}}
- {name: admin@tallinn, context: {cluster: lab, user: auditor-7730}}
- {name: ci@oslo, context: {cluster: lab, user: viewer}}
users:
- {name: viewer, user: {token: not-a-real-token}}
- {name: auditor-7730, user: {client-certificate-data: $cert}}
EOF
