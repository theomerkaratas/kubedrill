source /questions/_shared/exam.sh
eq "blue has message blue" hx-multi configmap/blue-hello '{.data.message}' blue
eq "green has message green" hx-multi configmap/green-hello '{.data.message}' green
eq "green has 2 replicas" hx-multi deployment/green-hello '{.spec.replicas}' 2
