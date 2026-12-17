source /questions/_shared/exam.sh
run "Both lantern CRDs are listed" 'grep -qx lanterns.lab.kubedrill.io /course/crd-28/crds && grep -qx wicks.lab.kubedrill.io /course/crd-28/crds'
run "Only CRDs of the group are listed" '! grep -v "^ *$" /course/crd-28/crds | grep -vq "\.lab\.kubedrill\.io$"'
