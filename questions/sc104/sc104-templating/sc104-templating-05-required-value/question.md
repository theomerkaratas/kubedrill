# Refuse to render without a value

Add a key `owner` to the data of the ConfigMap in the chart `/course/sc104/templating/5/hello`, taken from `.Values.owner`.

There must be **no default**: when `owner` is not given, rendering must fail with the message `owner is required`.

<details>
<summary>Hint</summary>

`{{ required "..." .Values.owner | quote }}`

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/sc104/templating/5/hello/templates/configmap.yaml <<'EOF'
  owner: {{ required "owner is required" .Values.owner | quote }}
EOF
```

</details>
