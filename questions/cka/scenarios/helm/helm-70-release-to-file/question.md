# Write down what is installed

Release `app` runs in Namespace `hz70`. Write its **chart version** (numbers only, like `1.2.3`) into `/course/hz70/chart-version.txt` and its **current revision number** into `/course/hz70/revision.txt`.

<details>
<summary>Hint 1</summary>

`helm list -n hz70`

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n hz70
echo 0.3.2 > /course/hz70/chart-version.txt
echo 3 > /course/hz70/revision.txt
```

Chart version and app version are independent. A chart can get ten releases while the app stays the same.

</details>
