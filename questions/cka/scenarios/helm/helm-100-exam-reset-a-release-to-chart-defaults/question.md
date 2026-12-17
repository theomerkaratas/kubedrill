# Reset a release to chart defaults

Release `sandbox` in Namespace `hx-reset` has collected experimental values over time. Upgrade it from `/course/helm-100/chart` so that it runs with the chart's **default values only**.

<details>
<summary>Hint</summary>

One flag discards the values of the previous release.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade sandbox /course/helm-100/chart -n hx-reset --reset-values
```

</details>
