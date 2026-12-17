# Immutable ConfigMap

Create ConfigMap `tax-rates` in Namespace `cx-rates` with `DE=19` and `TR=20`. It must be impossible to change its data later.

<details>
<summary>Hint</summary>

ConfigMaps have an `immutable` field.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata: {name: tax-rates, namespace: cx-rates}
immutable: true
data: {DE: "19", TR: "20"}
EOF
```

</details>
