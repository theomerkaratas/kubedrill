# Ship a CRD with a chart

Someone put the CRD of the chart in `/course/sc104/types/3/hello` into `templates/`. Fix the chart so that the CRD is shipped the right way, keeping the file name `widget-crd.yaml`.

<details>
<summary>Hint</summary>

The directory sits next to `templates/`, not inside it.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/types/3/hello
mkdir crds
mv templates/widget-crd.yaml crds/
```

</details>
