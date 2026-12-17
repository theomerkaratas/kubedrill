source /questions/_shared/exam.sh
kubectl delete crd installations.operator.tigera.io --ignore-not-found --timeout=60s
kubectl delete namespace tigera-operator --ignore-not-found --timeout=180s
fresh_dir /course/sim-g/14
node_sh <<'SH'
{
cat <<'YAML'
apiVersion: v1
kind: Namespace
metadata:
  name: tigera-operator
---
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: installations.operator.tigera.io
spec:
  group: operator.tigera.io
  scope: Cluster
  names: {kind: Installation, plural: installations, singular: installation}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
YAML
printf '          description: "'
head -c 300000 /dev/zero | tr '\0' x
printf '"\n'
} > /course/sim-g/14/tigera-operator.yaml
cat > /course/sim-g/14/custom-resources.yaml <<'YAML'
apiVersion: operator.tigera.io/v1
kind: Installation
metadata:
  name: default
spec:
  calicoNetwork:
    ipPools:
      - name: default-ipv4-ippool
        blockSize: 26
        cidr: 192.168.0.0/16
        encapsulation: VXLANCrossSubnet
        natOutgoing: Enabled
        nodeSelector: all()
YAML
SH
