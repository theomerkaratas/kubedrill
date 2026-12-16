# One command for the pipeline

The CI pipeline deploys the chart in `/course/25/chart`. It runs on every commit, so the same command must work when Release `reports` does not exist yet **and** when it already exists.

1. Write a single Helm command into `/course/25/deploy.sh` which deploys the chart as Release `reports` in Namespace `team-pavo`, in both situations. The Namespace does not exist yet
2. Prove it: run the script twice. Both runs must succeed

<details>
<summary>Hint 1</summary>

`helm install` fails if the Release exists, `helm upgrade` fails if it does not. One of them has a flag which solves this.

</details>

<details>
<summary>Hint 2</summary>

`helm upgrade --install ...` (don't forget `--create-namespace`)

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/25
echo 'helm upgrade --install reports /course/25/chart -n team-pavo --create-namespace --wait' > deploy.sh

bash deploy.sh   # installs: revision 1
bash deploy.sh   # upgrades: revision 2
helm history reports -n team-pavo
```

`helm install` fails if the Release exists and `helm upgrade` fails if it does not. `helm upgrade --install` (short: `-i`) does whichever is needed.

</details>
