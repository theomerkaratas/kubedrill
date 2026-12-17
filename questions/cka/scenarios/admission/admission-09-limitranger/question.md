# Where did these requests come from?

Namespace `ad09` has a LimitRange. Create a Pod `app` (image `busybox:1.36`, command `sleep 1d`) **without any resources**, then look at it. Write the memory limit it ended up with into `/course/ad09/limit.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n ad09 get pod app -o jsonpath='{.spec.containers[0].resources}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: ad09}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
EOF
kubectl -n ad09 get pod app -o jsonpath='{.spec.containers[0].resources.limits.memory}' > /course/ad09/limit.txt
```

You sent a Pod without resources, and a Pod with resources was stored.

</details>
