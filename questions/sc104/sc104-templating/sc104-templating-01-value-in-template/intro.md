A template reads user input from `.Values`. Whatever a user of the chart may want to change belongs in `values.yaml`, and the template only references it: `{{ .Values.some.key }}`.
