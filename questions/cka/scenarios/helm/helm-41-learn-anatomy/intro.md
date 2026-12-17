A **chart** is a folder of YAML files with holes in them. Helm fills the holes and sends the result to Kubernetes.

```text
chart/
├── Chart.yaml        who am I?  (name, version)
├── values.yaml       what goes into the holes, by default
└── templates/        the YAML with the holes

 templates  +  values  +  release name
                 │  helm renders
                 ▼
           plain Kubernetes YAML
                 │  helm sends
                 ▼
              cluster
```

A hole looks like `{{ .Values.replicas }}` (comes from values) or `{{ .Release.Name }}` (the name **you** pick when installing).

One installed copy of a chart is called a **release**. You can install the same chart ten times under ten names.
