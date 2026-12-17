source /questions/_shared/exam.sh
run "The chart renders its Deployment" 'o=$(helm template web /course/sc104/types/5/hello) && grep -q "kind: Deployment" <<<"$o"'
run "The chart renders its Service" 'o=$(helm template web /course/sc104/types/5/hello) && grep -q "kind: Service" <<<"$o"'
