source /questions/_shared/exam.sh
run "A sessions cache is rendered" 'o=$(helm template web /course/sc104/dependencies/4/app) && grep -q "name: web-sessions" <<<"$o"'
run "A pages cache is rendered" 'o=$(helm template web /course/sc104/dependencies/4/app) && grep -q "name: web-pages" <<<"$o"'
