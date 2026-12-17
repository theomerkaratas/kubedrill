source /questions/_shared/exam.sh
run "Only the supplied value is saved" 'grep -q "message: left-behind" /course/helm/102/values.yaml && ! grep -q replicas /course/helm/102/values.yaml'
