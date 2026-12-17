source /questions/_shared/learn.sh
gone() { [ -z "$(kubectl -n api08 get pod remove-me --ignore-not-found -o name)" ]; }
check "Pod remove-me is gone" gone
check "Pod keep still exists" kubectl -n api08 get pod keep
