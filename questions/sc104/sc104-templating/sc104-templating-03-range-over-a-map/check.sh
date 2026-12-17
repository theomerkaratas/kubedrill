source /questions/_shared/exam.sh
run "color: blue by default" 'helm template web /course/sc104/templating/3/hello -s templates/configmap.yaml | grep -Eq "color: .?blue"'
run "A new entry appears by itself" 'helm template web /course/sc104/templating/3/hello -s templates/configmap.yaml --set settings.region=north | grep -Eq "region: .?north"'
run "Booleans are rendered as strings" 'helm template web /course/sc104/templating/3/hello -s templates/configmap.yaml --set settings.debug=true | grep -q "debug: \"true\""'
run "message is still there" 'helm template web /course/sc104/templating/3/hello -s templates/configmap.yaml | grep -q "message:"'
