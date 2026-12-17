# Pass a file into a Release

The chart in `/course/22/banner` shows a message of the day, taken from the value `motd`. The message has been written by the support team and is in `/course/22/motd.txt`. It contains several lines and commas.

1. Install the chart as Release `banner` in Namespace `team-vela`. The Namespace does not exist yet
2. Set the value `motd` to the **content of the file**, without copying the text into your command or into a values file

<details>
<summary>Hint 1</summary>

`--set` would choke on the commas. There is a sibling flag which reads the value from a file.

</details>

<details>
<summary>Hint 2</summary>

`--set-file motd=<path>`

</details>

<details>
<summary>Show solution</summary>

```bash
cat /course/22/motd.txt

helm install banner /course/22/banner -n team-vela --create-namespace \
  --set-file motd=/course/22/motd.txt

kubectl -n team-vela get configmap banner-motd -o yaml
```

`--set-file key=path` reads the value from a file. With plain `--set`, commas would be read as separators between values.

</details>
