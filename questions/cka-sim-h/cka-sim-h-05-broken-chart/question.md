# Repair a chart and deploy it

A Helm chart is in `/course/sim-h/5/chart`. It has some mistakes. Fix them and deploy it with these specifications:

1. Release name `palette-app`
2. Everything in Namespace `h-palette`
3. Service type `NodePort`
4. `3` replicas
5. Application version `1.27.0`

Change `values.yaml` and `Chart.yaml` as needed, and inspect the templates to find the mistakes.

<details>
<summary>Hint</summary>

`helm lint` and `helm template` point you at the errors, one after the other.

</details>

<details>
<summary>Show solution</summary>

```bash
d=/course/sim-h/5/chart
cat > $d/Chart.yaml <<'EOF'
apiVersion: v2
name: palette
version: 0.3.0
appVersion: "1.27.0"
EOF
printf 'replicas: 3
serviceType: NodePort
' > $d/values.yaml
cat > $d/templates/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: {{ .Release.Name }}
spec:
  type: {{ .Values.serviceType }}
  selector:
    app: {{ .Release.Name }}
  ports:
    - port: 80
EOF
helm install palette-app $d -n h-palette
kubectl -n h-palette rollout status deployment palette-app --timeout=240s
```

</details>
