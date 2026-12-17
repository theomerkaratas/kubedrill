# Find a container with crictl

1. In Namespace `project-bison`, create a Pod `bison-web` with image `httpd:2-alpine` and label `tier=internal`. It must run on node `cka-control-plane` (your terminal is already on that node)
2. Using `crictl`, find the container of that Pod. Write its ID and its `info.runtimeType` into `/course/sim-c/17/container.txt`
3. Using `crictl`, write the logs of the container into `/course/sim-c/17/container.log`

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
  name: bison-web
  namespace: project-bison
  labels: {tier: internal}
spec:
  nodeName: cka-control-plane
  containers:
    - {name: main, image: "httpd:2-alpine"}
EOF
kubectl -n project-bison wait --for=condition=Ready pod/bison-web --timeout=180s
sleep 3
id=$(crictl ps -q --label io.kubernetes.pod.name=bison-web --label io.kubernetes.pod.namespace=project-bison)
echo "$id $(crictl inspect "$id" | grep -m1 '"runtimeType"' | cut -d'"' -f4)" > /course/sim-c/17/container.txt
crictl logs "$id" > /course/sim-c/17/container.log 2>&1
```

</details>
