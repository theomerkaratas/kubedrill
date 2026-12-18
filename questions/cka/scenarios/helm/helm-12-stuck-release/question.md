# Nobody can upgrade this release

A colleague's laptop died in the middle of a `helm upgrade` of Release `draco-api` in Namespace `team-draco`. Since then nobody can upgrade it. Helm answers with `another operation (install/upgrade/rollback) is in progress`.

1. Find the current status of the Release and write it to `/course/12/status.txt`, for example `deployed`
2. Get the Release back to the last revision that worked
3. Then set the value `logLevel` to `warn` through Helm, staying on chart version `6.7.0`

<details>
<summary>Hint 1</summary>

`helm list` hides Releases in some states. Once you can see it, a command which restores an earlier revision will unblock it.

</details>

<details>
<summary>Hint 2</summary>

`helm list -a` shows the status, `helm history` shows the last good revision, `helm rollback` goes back to it.

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n team-draco            # may show nothing at all
helm list -n team-draco -a         # STATUS: pending-upgrade
echo pending-upgrade > /course/12/status.txt

helm history draco-api -n team-draco
helm rollback draco-api 1 -n team-draco --wait

helm upgrade draco-api podinfo/podinfo -n team-draco --version 6.7.0 \
  --reuse-values --set logLevel=warn --wait
helm history draco-api -n team-draco
```

Helm stores the state of an operation in the Release itself. If the client dies, the revision stays in `pending-upgrade` and blocks further upgrades. A rollback to the last good revision clears it. Use `-a` to make sure `helm list` shows Releases in every state.

</details>
