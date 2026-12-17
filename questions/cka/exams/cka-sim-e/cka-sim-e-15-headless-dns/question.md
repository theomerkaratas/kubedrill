# DNS names of individual Pods

StatefulSet `shard` in Namespace `e-shards` expects a governing Service named `shard-hl`, which does not exist yet.

1. Create the headless Service `shard-hl` on port `80` for its Pods (label `app=shard`)
2. Write the fully qualified DNS name under which the Pod `shard-1` can be reached into `/course/sim-e/15/fqdn`

<details>
<summary>Hint</summary>

`<pod>.<service>.<namespace>.svc.<cluster domain>`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: shard-hl, namespace: e-shards}
spec:
  clusterIP: None
  selector: {app: shard}
  ports: [{port: 80}]
EOF
echo shard-1.shard-hl.e-shards.svc.cluster.local > /course/sim-e/15/fqdn
```

</details>
