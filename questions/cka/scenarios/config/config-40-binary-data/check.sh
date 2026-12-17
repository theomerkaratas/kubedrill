source /questions/_shared/exam.sh
run "The bytes are stored under binaryData" '[ "$(kubectl -n config-40 get configmap assets -o jsonpath="{.binaryData.logo\.bin}")" = "$(base64 -w0 /course/config/40/logo.bin)" ]'
