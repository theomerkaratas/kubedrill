source /questions/_shared/exam.sh
run "global.region is eu-west-1" 'helm show values /course/sc104/dependencies/5/app | grep -A1 "^global:" | grep -q "region: eu-west-1"'
run "The parent uses it" 'o=$(helm template web /course/sc104/dependencies/5/app -s templates/configmap.yaml --set global.region=probe-1) && grep -q "region: probe-1" <<<"$o"'
run "The subchart uses it" 'o=$(helm template web /course/sc104/dependencies/5/app -s charts/api/templates/configmap.yaml --set global.region=probe-2) && grep -q "region: probe-2" <<<"$o"'
