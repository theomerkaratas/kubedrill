source /questions/_shared/learn.sh
on "$CONTROLPLANE" 'rm -f /etc/kubernetes/manifests/node-web.yaml'
fresh_ns project-mole
