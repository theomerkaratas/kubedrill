# A token for a pipeline

1. Issue a token for ServiceAccount `bot` in Namespace `rb10`, valid for `1h`, and save it into `/course/rb10/token`
2. Try it: `kubectl auth whoami --token="$(cat /course/rb10/token)"` (with a kubeconfig that has no other credentials)

<details>
<summary>Hint 1</summary>

`kubectl create token --help`

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n rb10 create token bot --duration=1h > /course/rb10/token`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb10 create token bot --duration=1h > /course/rb10/token
```

A token is three base64 parts separated by dots (a JWT). The middle part contains who it is for and when it expires.

</details>
