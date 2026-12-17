source /questions/_shared/exam.sh
eq "LOG_LEVEL is debug" kx-cfg configmap/web-settings '{.data.LOG_LEVEL}' debug
eq "REGION is eu" kx-cfg configmap/web-settings '{.data.REGION}' eu
