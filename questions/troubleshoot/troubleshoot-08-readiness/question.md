# 0/1 Running

Deployment `feed` in Namespace `ts-news` shows `Running`, but it never becomes `Ready`. The app is a default nginx, which only serves the path `/`.

Fix the Deployment. It must keep a readiness probe.

<details>
<summary>Hint 1</summary>

`describe` the Pod: the probe failure includes the HTTP status code.

</details>

<details>
<summary>Hint 2</summary>

A `404` means the server answered, but not on that path.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-news describe pods | grep -A8 Events

kubectl -n ts-news patch deployment feed --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/path","value":"/"}]'
kubectl -n ts-news rollout status deployment/feed --timeout=150s
```

A failing readiness probe does not restart anything. It removes the Pod from the endpoints of its Services.

</details>
