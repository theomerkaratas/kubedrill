source /questions/_shared/exam.sh
run "No cache by default" 'out=$(helm template web /course/sc104/dependencies/2/hello) && ! grep -q "web-cache" <<<"$out"'
run "cache is rendered when enabled" 'helm template web /course/sc104/dependencies/2/hello --set cache.enabled=true | grep -q "name: web-cache"'
run "hello itself is still rendered" 'helm template web /course/sc104/dependencies/2/hello | grep -q "name: web-hello"'
