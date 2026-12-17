source /questions/_shared/learn.sh
check "helm.txt has the image from the release manifest" file_is /course/h49/helm.txt nginx:1.27-alpine
check "live.txt has the image from the cluster" file_is /course/h49/live.txt nginx:1.25-alpine
