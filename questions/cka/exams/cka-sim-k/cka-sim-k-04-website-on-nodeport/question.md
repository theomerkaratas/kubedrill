# A website that does not answer

Deployment `flyer-web` in Namespace `k-flyer` serves a static website, which should be reachable on node port `31842`:

```
curl http://cka-control-plane:31842
```

It is not working. Troubleshoot and fix it.

<details>
<summary>Hint</summary>

Does the Service have endpoints? When it does, is it sending them traffic on the right port?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n k-flyer patch svc flyer-web --type=json -p '[{"op":"replace","path":"/spec/selector","value":{"app":"flyer-web"}},{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

</details>
