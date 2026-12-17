source /questions/_shared/exam.sh
d=/course/sc104/testing/4
fresh_dir $d
learn_chart $d/hello
on "$CONTROLPLANE" "cat >> $d/hello/values.yaml" <<'YAML'
resources:
  limits:
    cpu: 200m
    memory: 128Mi
YAML
on "$CONTROLPLANE" "cat >> $d/hello/templates/deployment.yaml" <<'YAML'
          resources:
            {{- toYaml .Values.resources | nindent 4 }}
YAML
