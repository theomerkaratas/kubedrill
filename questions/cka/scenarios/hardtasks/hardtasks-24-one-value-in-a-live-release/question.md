# Change one value in a live release

Release `status-page` in Namespace `hard-helm` was installed from `/course/hard/24/chart` with several custom values.

Scale it to **3** replicas through Helm. Every other value that was set on the release must still be set afterwards.

Then write the revision number the release has now into `/course/hard/24/revision`.

<details>
<summary>Hint</summary>

`helm get values` before and after.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade status-page /course/hard/24/chart -n hard-helm --reuse-values --set replicas=3
helm list -n hard-helm -o json | jq -r '.[0].revision' > /course/hard/24/revision
```

</details>
