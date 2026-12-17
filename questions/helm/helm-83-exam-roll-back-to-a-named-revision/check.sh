source /questions/_shared/exam.sh
eq "Message is stable" hx-search configmap/indexer-hello '{.data.message}' stable
eq "Image tag is the good one" hx-search deployment/indexer-hello '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
