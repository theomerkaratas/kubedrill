source /questions/_shared/exam.sh
run "The rules of the Service are saved" 'grep -q "yx-nat/inventory" /course/nodenet-24/rules'
