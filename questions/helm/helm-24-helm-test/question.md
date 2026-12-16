# The smoke test fails

Release `status-api` in Namespace `team-hydra` was installed from `/course/24/status-api`. The Pod is running, but users cannot reach the application. The chart contains a smoke test.

1. Run the tests of the Release and find out what is wrong
2. Fix the Release through Helm
3. The tests of the Release must pass

<details>
<summary>Hint 1</summary>

Run the test first and see what it does. Then compare the port the Service sends traffic to with the port nginx listens on.

</details>

<details>
<summary>Hint 2</summary>

`helm test <release> -n <ns>`, `helm get manifest <release> -n <ns>`. The port comes from the value `targetPort`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm test status-api -n team-hydra --timeout 60s || true

helm get values status-api -n team-hydra
helm get manifest status-api -n team-hydra
```

The Service sends traffic to `targetPort: 8080`, but nginx listens on port `80`. The port comes from the value `targetPort`.

```bash
helm upgrade status-api /course/24/status-api -n team-hydra --reuse-values --set targetPort=80 --wait
helm test status-api -n team-hydra --timeout 60s
```

Chart tests are Pods with the annotation `helm.sh/hook: test`. A test passes if its container exits with code `0`.

</details>
