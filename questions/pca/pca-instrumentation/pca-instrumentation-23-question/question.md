What is the textfile collector of the Node Exporter for?

- [x] Exposing metrics that other processes, such as cron jobs, write into files
- [ ] Reading log files line by line, and turning each of the lines into a sample
- [ ] Scraping the text of web pages, and turning the words into metrics for the node
- [ ] Storing the data of Prometheus in text files, so that they can be read by hand

---

A job writes a .prom file in the exposition format and the Node Exporter serves it with its other metrics.
