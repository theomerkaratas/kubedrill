What does `avg_over_time(temperature_celsius[1h])` compute?

- [ ] The rate of change per hour of the temperature, for each of the series
- [x] For each series, the average of its samples in the last hour
- [ ] The average across all series at this moment, which is taken from the newest samples
- [ ] The number of series that have a sample in the last hour for this metric

---

`_over_time` functions aggregate along time, `avg()` aggregates across series.
