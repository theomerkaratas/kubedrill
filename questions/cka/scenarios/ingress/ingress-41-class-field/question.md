# Which controller?

Create IngressClass `ingress-41-edge` with controller `kubedrill.io/edge`, and Ingress `edge` in `ingress-41` using that class, sending `/` to Service `edge` port `80`. Only the objects are checked.

<details>
<summary>Hint</summary>

The IngressClass is cluster-scoped. `kubectl create ingress --class`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: IngressClass
metadata: {name: ingress-41-edge}
spec:
  controller: kubedrill.io/edge
YAML
kubectl -n ingress-41 create ingress edge --class=ingress-41-edge --rule='/*=edge:80'
```

</details>
