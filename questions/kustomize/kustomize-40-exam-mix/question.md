# Put it all together

This one combines the commands from the previous questions. Time yourself: aim for under 6 minutes.

There is a base for application `travel` in `/course/k40/base`. Create an overlay in `/course/k40/overlays/prod` which:

1. Deploys into the existing Namespace `k-travel`
2. Prefixes all names with `prod-`
3. Runs `2` replicas
4. Uses image tag `1.27-alpine`
5. Adds the label `env: prod`, **without** changing any selectors
6. Generates a ConfigMap `travel-config` with `CURRENCY=EUR`

Deploy it. Do not modify the base.

<details>
<summary>Hint 1</summary>

Take the requirements one by one. Each of them is a single field in the `kustomization.yaml`, and you don't need any patch.

</details>

<details>
<summary>Hint 2</summary>

`resources`, `namespace`, `namePrefix`, `replicas`, `images`, `labels` and `configMapGenerator`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/k40/overlays/prod && cd /course/k40/overlays/prod
cat > kustomization.yaml <<EOF
resources:
  - ../../base
namespace: k-travel
namePrefix: prod-
replicas:
  - name: travel
    count: 2
images:
  - name: nginx
    newTag: 1.27-alpine
labels:
  - pairs:
      env: prod
configMapGenerator:
  - name: travel-config
    literals:
      - CURRENCY=EUR
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-travel get deploy,svc,configmap --show-labels
```

`replicas` and `images` refer to the names as they are in the base, before the prefix is added. `labels` leaves selectors alone unless you set `includeSelectors: true`.

</details>
