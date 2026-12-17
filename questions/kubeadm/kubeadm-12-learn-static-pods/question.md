# Create a Pod without the API server

Prove it to yourself.

1. Create a file `/etc/kubernetes/manifests/hello-static.yaml` with an ordinary Pod named `hello-static`, image `nginx:1.27-alpine`. **Do not use `kubectl apply`**
2. Watch `kubectl get pods`. What is the Pod called, and why?
3. Try `kubectl delete pod` on it, and look again a few seconds later

Leave the file in place, so that the Pod is running when you click Check.

<details>
<summary>Hint 1</summary>

`kubectl run hello-static --image=nginx:1.27-alpine --dry-run=client -o yaml` prints the YAML for you.

</details>

<details>
<summary>Hint 2</summary>

Redirect that output into `/etc/kubernetes/manifests/hello-static.yaml`, then `kubectl get pods -w`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl run hello-static --image=nginx:1.27-alpine --dry-run=client -o yaml > /etc/kubernetes/manifests/hello-static.yaml

for i in $(seq 60); do kubectl get pod hello-static-cka-control-plane >/dev/null 2>&1 && break; sleep 2; done
kubectl wait --for=condition=Ready pod/hello-static-cka-control-plane --timeout=180s
```

The Pod is called `hello-static-cka-control-plane`: its name plus the node it lives on. If you delete it, it comes back, because what you deleted was only the mirror. The source of truth is the file.

</details>
