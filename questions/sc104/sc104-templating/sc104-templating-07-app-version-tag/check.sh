source /questions/_shared/exam.sh
run "The default tag is the appVersion" 'helm template demo /course/sc104/templating/7/hello | grep -q "image: \"nginx:1.27-alpine\""'
run "image.tag still wins" 'helm template demo /course/sc104/templating/7/hello --set image.tag=1.26-alpine | grep -q "image: \"nginx:1.26-alpine\""'
run "values.yaml is unchanged" 'grep -q "tag: \"\"" /course/sc104/templating/7/hello/values.yaml'
