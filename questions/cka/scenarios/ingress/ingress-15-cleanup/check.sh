source /questions/_shared/learn.sh
gone() { [ -z "$(kubectl -n ig15 get ingress help --ignore-not-found -o name)" ]; }
check "The Ingress for the old backend is gone" gone
check "The Ingress for docs-v2 remains" kubectl -n ig15 get ingress portal
