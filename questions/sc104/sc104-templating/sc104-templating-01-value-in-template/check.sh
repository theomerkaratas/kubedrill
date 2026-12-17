source /questions/_shared/exam.sh
run "The default port is 8080" 'helm template web /course/sc104/templating/1/hello -s templates/service.yaml | grep -q "port: 8080"'
run "The port follows service.port" 'helm template web /course/sc104/templating/1/hello -s templates/service.yaml --set service.port=9191 | grep -q "port: 9191"'
