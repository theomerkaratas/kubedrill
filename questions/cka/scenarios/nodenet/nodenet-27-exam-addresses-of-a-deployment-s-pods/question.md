# Addresses of a Deployment's Pods

Write the IP addresses of the Pods labelled `app=relay` in Namespace `yx-ips` to `/course/nodenet-27/ips`, one per line.

<details>
<summary>Hint</summary>

`-o wide`, or jsonpath over `.status.podIP`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n yx-ips get pods -l app=relay -o jsonpath='{range .items[*]}{.status.podIP}{"\n"}{end}' > /course/nodenet-27/ips
```

</details>
