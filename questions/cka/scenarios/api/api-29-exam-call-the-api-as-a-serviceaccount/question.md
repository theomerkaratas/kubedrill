# Call the API as a ServiceAccount

ServiceAccount `lister` in Namespace `px-bot` may list ConfigMaps there. Create a short-lived token for it and use **curl** against the API server to list the ConfigMaps of `px-bot`. Save the JSON response to `/course/api-29/configmaps.json`.

<details>
<summary>Hint</summary>

`kubectl create token`, and the path is `/api/v1/namespaces/<ns>/configmaps`.

</details>

<details>
<summary>Show solution</summary>

```bash
t=$(kubectl -n px-bot create token lister)
s=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
curl -s --cacert /etc/kubernetes/pki/ca.crt -H "Authorization: Bearer $t" $s/api/v1/namespaces/px-bot/configmaps > /course/api-29/configmaps.json
```

</details>
