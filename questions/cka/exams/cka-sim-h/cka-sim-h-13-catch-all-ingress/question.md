# An Ingress for any host

Deployment `gallery` in Namespace `h-gallery` is exposed by Service `gallery-svc`. Create Ingress `gallery-ing` in that Namespace:

- `ingressClassName: h-nginx`
- path `/`, pathType `Prefix`, backend `gallery-svc` on port `80`
- annotation `nginx.ingress.kubernetes.io/ssl-redirect: "false"`
- no `host` in the rule, so it applies to any host

No ingress controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

`kubectl create ingress --help`: a rule may start with `/`, and there is an `--annotation` flag.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-gallery create ingress gallery-ing --class=h-nginx --rule='/*=gallery-svc:80' --annotation nginx.ingress.kubernetes.io/ssl-redirect=false
```

</details>
