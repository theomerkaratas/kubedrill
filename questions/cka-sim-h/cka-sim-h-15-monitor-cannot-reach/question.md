# The monitor reports errors

Pod `orchid-app` in Namespace `h-orchid` is an nginx on container port `80`, exposed by ClusterIP Service `orchid-svc`. Pod `orchid-probe` checks it continuously through that Service, at `http://orchid-svc`.

Recently `orchid-probe` started logging errors. Read its logs, find the cause and fix it. Don't change `orchid-probe`.

<details>
<summary>Hint</summary>

Compare the URL the probe calls with the ports of the Service.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n h-orchid patch svc orchid-svc --type=json -p '[{"op":"replace","path":"/spec/ports/0/port","value":80},{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

</details>
