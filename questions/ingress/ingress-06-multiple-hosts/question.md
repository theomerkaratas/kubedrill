# Two hostnames, one Ingress

Create an Ingress `sites` in Namespace `ig06`: host `shop.example.com` goes to Service `shop` port `80`, and host `blog.example.com` goes to Service `blog` port `80`. Both as prefix `/`.

<details>
<summary>Hint 1</summary>

`--rule` can be repeated.

</details>

<details>
<summary>Hint 2</summary>

`--rule='shop.example.com/*=shop:80'` and the same for the blog.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig06 create ingress sites --rule='shop.example.com/*=shop:80' --rule='blog.example.com/*=blog:80'
```

The controller looks at the `Host` header of the request to choose the rule.

</details>
