Which expression is the ratio of 5xx responses to all responses?

- [ ] `rate(http_requests_total{code=~"5.."}[5m]) / 100`, which scales the rate to a percentage
- [x] `sum(rate(http_requests_total{code=~"5.."}[5m])) / sum(rate(http_requests_total[5m]))`
- [ ] `count(http_requests_total{code=~"5.."})`, which counts the series with a code of 5xx
- [ ] `http_requests_total{code=~"5.."} - http_requests_total`, which subtracts all of the requests

---

Sum both sides first. Without that, division matches series with identical labels and each 5xx series would be divided by itself.
