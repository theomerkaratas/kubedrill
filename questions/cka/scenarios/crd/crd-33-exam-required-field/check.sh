source /questions/_shared/exam.sh
soon "A Zone without domain is rejected" '! printf "apiVersion: lab.kubedrill.io/v1\nkind: Zone\nmetadata: {name: empty, namespace: kx-dns}\nspec: {ttl: 5}\n" | kubectl apply --dry-run=server -f -'
soon "A Zone with domain is accepted" 'printf "apiVersion: lab.kubedrill.io/v1\nkind: Zone\nmetadata: {name: ok, namespace: kx-dns}\nspec: {domain: a.b}\n" | kubectl apply --dry-run=server -f -'
