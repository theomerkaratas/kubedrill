# The two version numbers

The developers released version 2.0 of their app, and you have to ship it as a new chart.

1. In `/course/h50/chart/Chart.yaml`, set the chart version to `0.2.0` and the app version to `2.0`
2. Package the chart into `/course/h50/` and look at the name of the file you get. Which of the two numbers is in it?
3. Install **the package** (the `.tgz`) as release `ship` in Namespace `h50`
4. Find both numbers again in `helm list -n h50`

<details>
<summary>Hint 1</summary>

`helm package <chart-dir> -d <output-dir>`

</details>

<details>
<summary>Hint 2</summary>

`helm install ship /course/h50/hello-0.2.0.tgz -n h50`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/h50
sed -i 's/^version:.*/version: 0.2.0/; s/^appVersion:.*/appVersion: "2.0"/' chart/Chart.yaml
helm package chart -d /course/h50
helm install ship /course/h50/hello-0.2.0.tgz -n h50
helm list -n h50
```

The file is called `hello-0.2.0.tgz`: packages are named after the **chart** version. The app version is only information, shown in the `APP VERSION` column.

</details>
