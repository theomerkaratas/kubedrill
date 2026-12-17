source /questions/_shared/exam.sh
run "The new chart passes helm lint" 'helm lint /course/sim-f/12/new-version'
check "landing-v2 is deployed" deployed f-landing landing-v2
run "landing-v1 is uninstalled" 'out=$(helm list -n f-landing -q) && ! grep -qx landing-v1 <<<"$out"'
