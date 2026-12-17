source /questions/_shared/learn.sh
check "Release quiet is installed" deployed h46 quiet
check "The Deployment exists" kubectl -n h46 get deployment quiet-hello
no_service() { ! kubectl -n h46 get service quiet-hello; }
check "No Service was created" no_service
with_service() { helm template quiet /course/h46/chart --set service.enabled=true | grep -q '^kind: Service'; }
check "With service.enabled=true the chart still renders the Service" with_service
