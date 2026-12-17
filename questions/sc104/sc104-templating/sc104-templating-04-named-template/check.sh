source /questions/_shared/exam.sh
run "hello.labels is defined" 'grep -q "define \"hello.labels\"" /course/sc104/templating/4/hello/templates/_helpers.tpl'
run "The ConfigMap includes it" 'grep -q "include \"hello.labels\"" /course/sc104/templating/4/hello/templates/configmap.yaml'
run "The Service includes it" 'grep -q "include \"hello.labels\"" /course/sc104/templating/4/hello/templates/service.yaml'
run "The ConfigMap has both labels" 'o=$(helm template web /course/sc104/templating/4/hello -s templates/configmap.yaml) && grep -q "team: platform" <<<"$o" && grep -q "release: web" <<<"$o"'
run "The Service has both labels" 'o=$(helm template web /course/sc104/templating/4/hello -s templates/service.yaml) && grep -q "team: platform" <<<"$o" && grep -q "release: web" <<<"$o"'
