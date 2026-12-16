# Freeze a rollout

You are about to make several changes to Deployment `web` in Namespace `wl11` and want a single rollout at the end. **Pause** its rollouts.

<details>
<summary>Hint 1</summary>

`kubectl rollout --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl11 rollout pause deploy/web
```

Do not forget the resume. A forgotten pause is a classic reason why "my deploy does nothing".

</details>
