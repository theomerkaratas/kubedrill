source /questions/_shared/exam.sh
run "The Bitnami URL is saved" 'grep -qiE "^https://(charts\.bitnami\.com/bitnami|artifacthub\.io/packages/helm/bitnami/nginx|registry-1\.docker\.io/bitnamicharts)" /course/sim-k/2/nginx-helm-url.txt || grep -qiE "^oci://registry-1\.docker\.io/bitnamicharts" /course/sim-k/2/nginx-helm-url.txt'
