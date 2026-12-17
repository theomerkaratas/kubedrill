# Where does that chart live?

Use `helm` to search Artifact Hub for the **Bitnami** version of the `nginx` chart, and save its URL into `/course/sim-k/2/nginx-helm-url.txt`.

(This task needs internet access.)

<details>
<summary>Hint</summary>

`helm search hub --help`. `--list-repo-url` adds the repository URL.

</details>

<details>
<summary>Show solution</summary>

```bash
helm search hub nginx --list-repo-url -o json | tr '{' '\n' | grep -i 'bitnami/nginx"' | head -1 | grep -oE 'https://[^"]*bitnami[^"]*' | head -1 > /course/sim-k/2/nginx-helm-url.txt
```

</details>
