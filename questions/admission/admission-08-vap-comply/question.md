# Get past the policy

Namespace `ad08` refuses a plain `kubectl create configmap settings`. Create ConfigMap `settings` in it anyway, **without changing or removing the policy**. Your team is called `payments`.

<details>
<summary>Hint 1</summary>

Try it first and read the error.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: ConfigMap
metadata:
  name: settings
  namespace: ad08
  labels: {team: payments}
EOF
```

The message came from the `message` field of the policy. Good policies say how to comply.

</details>
