What is tail-based sampling in distributed tracing?

- [ ] Only the last span of a trace is stored
- [x] The decision to keep a trace is made after the trace is complete, so errors and slow traces can be kept
- [ ] Traces are sampled by the clients before sending
- [ ] Traces are dropped after a fixed number of spans

---

Head-based sampling decides at the start of a trace. Tail-based sampling needs a component such as the OpenTelemetry Collector to buffer whole traces.
