# Update a bare Pod

Update the image of Pod `solo` in `pods-37` to `nginx:1.27-alpine` **without** deleting the Pod.

<details>
<summary>Hint</summary>

`kubectl set image pod/...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pods-37 set image pod/solo solo=nginx:1.27-alpine
```

</details>
