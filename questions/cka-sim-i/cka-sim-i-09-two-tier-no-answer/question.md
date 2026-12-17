# A service without an answer

In Namespace `i-echo`, the application should be reachable through Service `echo-front`. Pod `echo-client` is used to test it:

```
kubectl -n i-echo exec echo-client -- wget -qO- -T 3 http://echo-front
```

At the moment there is no response. Troubleshoot and fix it. You may delete and recreate Service `echo-front` if you like.

<details>
<summary>Hint</summary>

Does the Service have endpoints at all?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-echo patch svc echo-front --type=json -p '[{"op":"replace","path":"/spec/selector","value":{"app":"echo-web"}}]'
```

</details>
