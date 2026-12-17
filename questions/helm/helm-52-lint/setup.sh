source /questions/_shared/learn.sh
fresh_ns hx52
fresh_dir /course/hx52
learn_chart /course/hx52/chart
on "$CONTROLPLANE" 'echo "broken: [unclosed" >> /course/hx52/chart/values.yaml'
