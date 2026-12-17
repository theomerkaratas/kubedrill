source /questions/_shared/exam.sh
run "User deniz" 'openssl req -in /course/certs/59/deniz.csr -noout -subject -nameopt multiline | grep -E "commonName += deniz"'
run "Group auditors" 'openssl req -in /course/certs/59/deniz.csr -noout -subject -nameopt multiline | grep -E "organizationName += auditors"'
