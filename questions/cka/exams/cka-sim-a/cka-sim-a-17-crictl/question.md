# Find a container with crictl

1. In Namespace `project-lynx`, create a Pod `lynx-web` with image `httpd:2-alpine` and label `tier=edge`. It must run on node `cka-control-plane` (your terminal is already on that node)
2. Using `crictl`, find the container of that Pod. Write its ID and its `info.runtimeType` into `/course/sim-a/17/container.txt`
3. Using `crictl`, write the logs of the container into `/course/sim-a/17/container.log`

<details>
<summary>Hint</summary>

`nodeName` skips the scheduler. `crictl ps`, `crictl inspect`, `crictl logs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: lynx-web
  namespace: project-lynx
  labels: {tier: edge}
spec:
  nodeName: cka-control-plane
  containers:
    - {name: main, image: "httpd:2-alpine"}
EOF
kubectl -n project-lynx wait --for=condition=Ready pod/lynx-web --timeout=180s
sleep 3
id=$(crictl ps -q --label io.kubernetes.pod.name=lynx-web --label io.kubernetes.pod.namespace=project-lynx)
echo "$id $(crictl inspect "$id" | grep -m1 '"runtimeType"' | cut -d'"' -f4)" > /course/sim-a/17/container.txt
crictl logs "$id" > /course/sim-a/17/container.log 2>&1
```

</details>
