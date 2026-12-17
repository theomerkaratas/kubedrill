# Resolve a Service and a Pod

In Namespace `g-dns`:

1. Create Pod `web-resolver` with image `nginx:1.27-alpine` and expose it inside the cluster as ClusterIP Service `web-resolver-svc` on port `80`
2. From a temporary Pod with image `busybox:1.28`, run `nslookup` for the Service and save the output to `/course/sim-g/6/web.svc`
3. Do the same for the Pod, using its IP address or its Pod DNS name (like `10-244-1-7.g-dns.pod`), and save the output to `/course/sim-g/6/web.pod`

The two files must show the ClusterIP of the Service and the IP of the Pod.

<details>
<summary>Hint</summary>

`kubectl run tmp --rm -i --restart=Never --image=busybox:1.28 -- nslookup <name> > file`. Use 1.28: nslookup in newer images behaves differently.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n g-dns"
$n run web-resolver --image=nginx:1.27-alpine
$n expose pod web-resolver --name=web-resolver-svc --port=80
$n wait --for=condition=Ready pod/web-resolver --timeout=180s
ip=$($n get pod web-resolver -o jsonpath='{.status.podIP}')
$n run tmp-dns --image=busybox:1.28 --restart=Never -- sleep 300
$n wait --for=condition=Ready pod/tmp-dns --timeout=180s
$n exec tmp-dns -- nslookup web-resolver-svc > /course/sim-g/6/web.svc
$n exec tmp-dns -- nslookup "${ip//./-}.g-dns.pod" > /course/sim-g/6/web.pod
$n delete pod tmp-dns --grace-period=1
```

</details>
