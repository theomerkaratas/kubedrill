source /questions/_shared/exam.sh
run "The new chart passes helm lint" 'helm lint /course/sim-i/4/next-release'
check "newsletter-v2 is deployed" deployed i-news newsletter-v2
run "newsletter-v1 is uninstalled" 'out=$(helm list -n i-news -q) && ! grep -qx newsletter-v1 <<<"$out"'
