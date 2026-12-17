source /questions/_shared/exam.sh
soon "operator can list sprinklers" 'kubectl auth can-i list sprinklers.lab.kubedrill.io -n kx-ops --as=system:serviceaccount:kx-ops:operator'
run "operator cannot delete them" '! kubectl auth can-i delete sprinklers.lab.kubedrill.io -n kx-ops --as=system:serviceaccount:kx-ops:operator'
