source /questions/_shared/learn.sh
check "token.txt contains the decoded value" file_is /course/cf06/token.txt blue-giraffe-42
check "Secret db has password s3cr3t" [ "$(kubectl -n cf06 get secret db -o jsonpath='{.data.password}' | base64 -d)" = s3cr3t ]
