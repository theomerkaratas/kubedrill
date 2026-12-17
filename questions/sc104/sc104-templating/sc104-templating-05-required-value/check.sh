source /questions/_shared/exam.sh
run "Rendering without owner fails with the message" '! o=$(helm template web /course/sc104/templating/5/hello 2>&1) && grep -q "owner is required" <<<"$o"'
run "Rendering with owner works" 'o=$(helm template web /course/sc104/templating/5/hello --set owner=alice -s templates/configmap.yaml) && grep -Eq "owner: .?alice" <<<"$o"'
