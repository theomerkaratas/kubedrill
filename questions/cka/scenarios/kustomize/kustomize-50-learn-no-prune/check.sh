source /questions/_shared/learn.sh
check "banner.yaml is no longer in the kustomization" on "$CONTROLPLANE" '! grep -q banner.yaml /course/k50/kustomization.yaml'
gone() { [ -z "$(kubectl -n k50 get configmap christmas-banner --ignore-not-found -o name)" ]; }
check "christmas-banner is gone from the cluster" gone
check "menu is still there" kubectl -n k50 get configmap menu
