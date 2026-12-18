source /questions/_shared/exam.sh
run "owner is unknown by default" 'helm template demo /course/sc104/templating/6/hello | grep -qx "  owner: \"unknown\""'
run "owner can be set" 'helm template demo /course/sc104/templating/6/hello --set owner=ann | grep -qx "  owner: \"ann\""'
run "owner is not in values.yaml" '! grep -q owner /course/sc104/templating/6/hello/values.yaml'
