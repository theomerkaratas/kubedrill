# Is the API server ready?

Save the **verbose** output of the API server's readiness endpoint to `/course/api/40/readyz.txt`.

<details>
<summary>Hint</summary>

`kubectl get --raw '/readyz?verbose'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get --raw '/readyz?verbose' > /course/api/40/readyz.txt
```

</details>
