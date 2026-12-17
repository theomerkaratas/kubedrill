source /questions/_shared/exam.sh
run "The file is still in the chart directory" 'test -f /course/sc104/publish/4/hello/local-secrets.env'
run "The package exists" 'test -f /course/sc104/publish/4/dist/hello-0.1.0.tgz'
run "The package does not contain the file" 'o=$(tar -tzf /course/sc104/publish/4/dist/hello-0.1.0.tgz) && ! grep -q local-secrets.env <<<"$o"'
