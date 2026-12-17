# A given node port

Expose Deployment `status` in `services-43` as NodePort Service `status` on node port `31907`, port `80`.

<details>
<summary>Hint</summary>

`kubectl create service nodeport --node-port` and then check the selector.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-43 create service nodeport status --tcp=80:80 --node-port=31907
```

</details>
