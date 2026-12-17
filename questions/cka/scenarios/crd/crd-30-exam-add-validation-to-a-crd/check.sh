source /questions/_shared/exam.sh
soon "Size 50 is rejected" '! printf "apiVersion: lab.kubedrill.io/v1\nkind: Pool\nmetadata: {name: big, namespace: kx-pool}\nspec: {size: 50}\n" | kubectl apply --dry-run=server -f -'
soon "Size 5 is accepted" 'printf "apiVersion: lab.kubedrill.io/v1\nkind: Pool\nmetadata: {name: ok, namespace: kx-pool}\nspec: {size: 5}\n" | kubectl apply --dry-run=server -f -'
