Every chart carries two version numbers, and they are constantly confused:

```text
Chart.yaml
  version: 0.1.0      the version of the PACKAGING  (templates, values)
  appVersion: "1.0"   the version of the SOFTWARE inside

helm list
  CHART         APP VERSION
  hello-0.1.0   1.0
```

Fix a typo in a template: bump `version`. Ship a new release of the software: bump `appVersion` (and `version`, because the chart changed too).

`helm install --version` always means the **chart** version.
