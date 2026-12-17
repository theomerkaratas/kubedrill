# Drill: Create an Ingress (3/5)

In Namespace `drins18` create an Ingress `blog` that routes host `blog.example.com`, path prefix `/`, to Service `blog-svc` on port `3000`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins18 create ingress blog --rule="blog.example.com/*=blog-svc:3000"
```

Try the next repetition without looking at the solution.

</details>
