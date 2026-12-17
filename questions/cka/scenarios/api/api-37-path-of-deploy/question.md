# Where does a Deployment live?

Write the API path (starting with `/`) of Deployment `web` in Namespace `api-37` to `/course/api/37/path.txt`.

<details>
<summary>Hint</summary>

Deployments are in group `apps`.

</details>

<details>
<summary>Show solution</summary>

```bash
echo /apis/apps/v1/namespaces/api-37/deployments/web > /course/api/37/path.txt
```

</details>
