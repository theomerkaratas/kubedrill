# What were the values back then?

Release `app` is installed in Namespace `hz59` from the chart in `/course/hz59/chart`. It is now at revision 3. Save the user supplied values of **revision 2** to `/course/hz59/rev2.yaml`.

<details>
<summary>Hint 1</summary>

`helm get values --help`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values app -n hz59 --revision 2 > /course/hz59/rev2.yaml
```

This answers "what did we change last Tuesday" without any Git history.

</details>
