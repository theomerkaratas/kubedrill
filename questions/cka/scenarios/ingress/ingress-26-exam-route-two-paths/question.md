# Route two paths

Create Ingress `media` in Namespace `ix-media` for host `media.example.com`: path `/images` goes to Service `images` port 80, and `/videos` to Service `videos` port 8080. Both as `Prefix`.

No ingress controller is needed. Only the resource is checked.

<details>
<summary>Hint</summary>

`kubectl create ingress --rule` can do it in one line.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ix-media create ingress media --rule='media.example.com/images*=images:80' --rule='media.example.com/videos*=videos:8080'
```

</details>
