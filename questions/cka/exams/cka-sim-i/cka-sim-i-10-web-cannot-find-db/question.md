# The web app cannot find its database

A two-tier application runs in Namespace `i-bistro`: Deployment `menu-web` and Deployment `menu-db` (which listens on port `3306` behind Service `menu-db`).

`menu-web` never becomes ready, because it cannot connect to the database. Its readiness probe shows you exactly what it tries. Fix the application, without changing the probe or the database.

<details>
<summary>Hint</summary>

`kubectl -n i-bistro describe deploy menu-web`: look at the environment variables the probe uses, and compare them with the Service.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-bistro set env deployment menu-web DB_HOST=menu-db DB_PORT=3306
kubectl -n i-bistro rollout status deployment menu-web --timeout=180s
```

</details>
