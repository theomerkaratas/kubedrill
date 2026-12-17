# Fix it without touching the Service

In Namespace `k-relay`, Service `relay-svc` should give access to Pod `relay-app`. Pod `relay-client` is there to test it:

```
kubectl -n k-relay exec relay-client -- wget -qO- -T 3 http://relay-svc
```

There is no response. Fix it **without altering Service `relay-svc` in any way**.

<details>
<summary>Hint</summary>

If the Service may not move towards the Pod, the Pod has to move towards the Service.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n k-relay label pod relay-app app=relay --overwrite
```

</details>
