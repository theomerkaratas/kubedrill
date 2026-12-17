# Get a file out of a container

Pod `box` in `pods-39` has a file `/var/result.txt`. Save its contents to `/course/pods/39/result.txt` on the control plane.

<details>
<summary>Hint</summary>

`kubectl exec box -- cat ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-39 exec box -- cat /var/result.txt > /course/pods/39/result.txt
```

</details>
