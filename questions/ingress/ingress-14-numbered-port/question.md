# A backend by port name

Create an Ingress `named` in Namespace `ig14` for host `named.example.com`, prefix `/`, to Service `web`, referencing the Service port **named `http`**.

<details>
<summary>Hint 1</summary>

`kubectl create ingress` accepts a port name after the colon: `web:http`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig14 create ingress named --rule='named.example.com/*=web:http'
```

If the Service port number changes later, this Ingress keeps working.

</details>
