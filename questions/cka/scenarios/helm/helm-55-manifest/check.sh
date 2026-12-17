source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "from-release" /course/hx55/manifest.yaml'; }
check "manifest.yaml contains the rendered message" t1
