source /questions/_shared/exam.sh
fresh_ns ckad-configmap-volume
fresh_dir /course/ckad/configmap-volume
kubectl -n ckad-configmap-volume apply -f - <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: nginx-conf
data:
  default.conf: |
    server {
      listen 8081;
      location / {
        default_type text/plain;
        return 200 "from configmap\n";
      }
    }
YAML
