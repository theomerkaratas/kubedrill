# Record two DNS lookups

In Namespace `h-lookup`:

1. Create Pod `lookup-target` with image `nginx:1.27-alpine` and expose it inside the cluster as Service `lookup-target-svc` on port `80`
2. Using image `busybox:1.28`, run `nslookup` for the Service name and save the output to `/course/sim-h/8/service.txt`
3. Run `nslookup` for the Pod by its IP-based DNS name (the IP with dashes, like `10-244-1-5.h-lookup.pod`) and save the output to `/course/sim-h/8/pod.txt`

<details>
<summary>Hint</summary>

`kubectl run tmp --image=busybox:1.28 --rm -i --restart=Never -- nslookup <name> > <file>`

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n h-lookup"
$n run lookup-target --image=nginx:1.27-alpine
$n expose pod lookup-target --name=lookup-target-svc --port=80
$n wait --for=condition=Ready pod/lookup-target --timeout=180s
ip=$($n get pod lookup-target -o jsonpath='{.status.podIP}')
$n run tmp-dns --image=busybox:1.28 --restart=Never -- sleep 300
$n wait --for=condition=Ready pod/tmp-dns --timeout=180s
$n exec tmp-dns -- nslookup lookup-target-svc > /course/sim-h/8/service.txt
$n exec tmp-dns -- nslookup "${ip//./-}.h-lookup.pod" > /course/sim-h/8/pod.txt
$n delete pod tmp-dns --grace-period=1
```

</details>
