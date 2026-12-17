# Blue and green

The base in `/course/k21/base` contains Deployment `shop` and Service `shop`. For a blue/green release, both versions must run **side by side in the same Namespace** `k-bluegreen`.

1. Create two overlays, `/course/k21/overlays/blue` and `/course/k21/overlays/green`
2. All names must be prefixed with `blue-` and `green-` respectively
3. Add the label `color: blue` or `color: green`, including to the **selectors**, so that each Service only selects its own Pods
4. Deploy both

<details>
<summary>Hint 1</summary>

A prefix alone is not enough: both Services would still select `app: shop` and therefore both sets of Pods.

</details>

<details>
<summary>Hint 2</summary>

`namePrefix: blue-` plus `labels:` with `pairs: {color: blue}` and `includeSelectors: true`. Repeat for green.

</details>

<details>
<summary>Show solution</summary>

```bash
for color in blue green; do
  mkdir -p /course/k21/overlays/$color
  cat > /course/k21/overlays/$color/kustomization.yaml <<EOF
resources:
  - ../../base
namespace: k-bluegreen
namePrefix: $color-
labels:
  - pairs:
      color: $color
    includeSelectors: true
EOF
  kubectl apply -k /course/k21/overlays/$color
done

kubectl -n k-bluegreen get deploy,svc,endpoints --show-labels
```

Both copies of the base have `app: shop`. Without the extra label in the selectors, each Service would send traffic to the Pods of both colors.

</details>
