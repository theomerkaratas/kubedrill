source /questions/_shared/exam.sh
check "The largest request is identified" file_is /course/resources/3/largest bravo
check "The smallest request is identified" file_is /course/resources/3/smallest charlie
check "The largest request in bytes is right" file_is /course/resources/3/bytes 754974720
