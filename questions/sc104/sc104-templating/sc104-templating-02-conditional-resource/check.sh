source /questions/_shared/exam.sh
run "serviceAccount.create defaults to false" 'helm show values /course/sc104/templating/2/hello | grep -A1 "^serviceAccount:" | grep -Eq "create: *false"'
run "No ServiceAccount by default" 'out=$(helm template web /course/sc104/templating/2/hello) && ! grep -q "kind: ServiceAccount" <<<"$out"'
run "web-hello is rendered when enabled" 'out=$(helm template web /course/sc104/templating/2/hello --set serviceAccount.create=true) && grep -A2 "kind: ServiceAccount" <<<"$out" | grep -q "name: web-hello"'
