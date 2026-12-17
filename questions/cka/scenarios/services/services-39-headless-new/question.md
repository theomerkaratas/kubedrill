# A Service without a virtual IP

Create headless Service `peers` in `services-39` for Pods labelled `app=peer`, port `7000`.

<details>
<summary>Hint</summary>

`clusterIP: None`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-39 create service clusterip peers --clusterip=None --tcp=7000:7000
kubectl -n services-39 set selector service peers app=peer
```

</details>
