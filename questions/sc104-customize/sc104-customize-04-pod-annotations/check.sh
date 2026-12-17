source /questions/_shared/exam.sh
run "The default is an empty map" 'helm show values /course/sc104/customize/4/hello | grep -Eq "^podAnnotations: *\{\}"'
run "No annotations by default" 'o=$(helm template web /course/sc104/customize/4/hello -s templates/deployment.yaml) && ! grep -q "annotations:" <<<"$o"'
run "A given annotation lands on the Pod template" 'o=$(helm template web /course/sc104/customize/4/hello -s templates/deployment.yaml --set podAnnotations.owner=alice) && grep -q "^      annotations:" <<<"$o" && grep -q "^        owner: alice" <<<"$o"'
