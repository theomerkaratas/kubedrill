source /questions/_shared/exam.sh
soon "No orphaned resources are left" '[ -z "$(kubectl -n kx-jobs get probe42s.lab.kubedrill.io -l state=orphaned -o name)" ]'
eq "The active one is still there" kx-jobs probe42s.lab.kubedrill.io/p-active '{.metadata.name}' p-active
