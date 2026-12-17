source /questions/_shared/exam.sh
run "All three CRDs are listed" 'for c in certificates issuers signingrequests; do grep -q "^$c.pki.kubedrill.io" /course/sim-d/9/crds || exit 1; done'
run "Only that group is listed" '[ -s /course/sim-d/9/crds ] && ! grep -v pki.kubedrill.io /course/sim-d/9/crds | grep -q .'
run "The field documentation is saved" 'grep -q "How long before expiry" /course/sim-d/9/renew-before'
