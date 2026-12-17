# A Service without an IP

Create a **headless** Service `web-pods` in Namespace `sv05` for Deployment `web`, port `80`. Then look it up from Pod `client`.

<details>
<summary>Hint 1</summary>

`kubectl expose` has a `--cluster-ip` flag.

</details>

<details>
<summary>Hint 2</summary>

`--cluster-ip=None`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv05 expose deploy web --name=web-pods --port=80 --cluster-ip=None
```

The lookup returns two addresses, one per replica.

</details>
