source /questions/_shared/exam.sh
eq "REGION" config-36 configmap/app-env '{.data.REGION}' eu-central
eq "RETRIES" config-36 configmap/app-env '{.data.RETRIES}' 7
