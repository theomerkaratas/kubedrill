# Killed for no reason

The Pod of Deployment `handbook` in Namespace `ts-docs` restarts every few seconds, although there is nothing wrong with the app. It is a plain nginx serving on port `80`.

Stop the restarts. The Deployment must keep a liveness probe.

<details>
<summary>Hint 1</summary>

Check the Events for `Unhealthy`.

</details>

<details>
<summary>Hint 2</summary>

Compare the port of the probe with the port nginx listens on.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-docs describe pods | grep -A8 Events

kubectl -n ts-docs patch deployment handbook --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/livenessProbe/httpGet/port","value":80}]'
kubectl -n ts-docs rollout status deployment/handbook --timeout=150s
```

A failing liveness probe **restarts** the container. A wrong one can take down a perfectly healthy app.

</details>
