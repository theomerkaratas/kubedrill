source /questions/_shared/exam.sh
fresh_dir /course/crd/40
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: probes.c40.kubedrill.io}
spec:
  group: c40.kubedrill.io
  scope: Namespaced
  names: {kind: Probe, plural: probes, singular: probe}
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
                interval: {type: string, description: "How long to wait between two checks, as a Go duration"}
YAML
