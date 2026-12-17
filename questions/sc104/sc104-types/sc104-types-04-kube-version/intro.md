`kubeVersion` in `Chart.yaml` is a SemVer constraint. Helm refuses to render or install the chart for a cluster outside of it. A `-0` suffix lets provider versions such as `1.31.2-gke.100` match.
