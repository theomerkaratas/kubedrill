helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-vega --ignore-not-found --timeout=120s
helm install vega-api podinfo/podinfo -n team-vega --create-namespace --version 6.7.0 \
  --set-string ui.message='vega v1' --wait --timeout 240s
helm upgrade vega-api podinfo/podinfo -n team-vega --version 6.7.0 \
  --set-string ui.message='vega v2' --wait --timeout 180s
helm upgrade vega-api podinfo/podinfo -n team-vega --version 6.7.0 \
  --set-string ui.message='vega v3' --set-string image.tag=6.7.0-hotfix
