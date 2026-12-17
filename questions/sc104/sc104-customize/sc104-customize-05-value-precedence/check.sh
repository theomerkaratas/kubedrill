source /questions/_shared/exam.sh
run "5 replicas, from prod.yaml" 'grep -q "replicas: 5" /course/sc104/customize/5/rendered.yaml'
run "Image tag from base.yaml" 'grep -q "nginx:1.26-alpine" /course/sc104/customize/5/rendered.yaml'
run "Message from the override" 'grep -Eq "message: .?launch day" /course/sc104/customize/5/rendered.yaml'
run "Rendered as release shop" 'grep -q "name: shop-hello" /course/sc104/customize/5/rendered.yaml'
