# Share one value with a subchart

The chart `/course/sc104/dependencies/5/app` has a subchart `charts/api`. Both ConfigMaps should show the same region, but the region is currently hardcoded as `unknown` in both templates.

Define it once in `/course/sc104/dependencies/5/app/values.yaml` as `global.region: eu-west-1` and make **both** templates read it from there.

<details>
<summary>Hint</summary>

`{{ .Values.global.region }}` works in the parent and in the subchart.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/dependencies/5/app
printf 'global:\n  region: eu-west-1\n' > values.yaml
cat > templates/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-app
data:
  region: {{ .Values.global.region }}
EOF
cat > charts/api/templates/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-api
data:
  region: {{ .Values.global.region }}
EOF
```

</details>
