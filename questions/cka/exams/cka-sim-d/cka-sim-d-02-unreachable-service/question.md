# A Service nobody can reach

The frontend team reports that Service `catalog` in Namespace `d-catalog` does not answer on port `80`. The Pods of Deployment `catalog` are running (nginx, port 80).

Fix the Service. Do not change the Deployment, and do not create a new Service.

<details>
<summary>Hint</summary>

Check the endpoints first. When they exist, check where they point.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n d-catalog patch service catalog --type=json -p '[{"op":"replace","path":"/spec/selector","value":{"app":"catalog"}},{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
```

</details>
