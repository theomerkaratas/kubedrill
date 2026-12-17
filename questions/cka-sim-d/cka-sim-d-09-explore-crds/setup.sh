source /questions/_shared/exam.sh
fresh_dir /course/sim-d/9
for kind in Certificate Issuer SigningRequest; do
  lower=$(echo "$kind" | tr 'A-Z' 'a-z')
  kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: ${lower}s.pki.kubedrill.io
spec:
  group: pki.kubedrill.io
  scope: Namespaced
  names: {kind: $kind, plural: ${lower}s, singular: $lower}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          properties:
            spec:
              type: object
              properties:
                renewBefore:
                  type: string
                  description: How long before expiry the certificate is replaced, for example 360h.
YAML
  kubectl wait --for=condition=Established "crd/${lower}s.pki.kubedrill.io" --timeout=60s </dev/null
done
