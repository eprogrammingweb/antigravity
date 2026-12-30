---
name: performance-optimization
description: Measures and improves frontend, PHP request, database, and resource performance without speculative tuning.
---

# Performance workflow

1. Define user workload, baseline environment, representative dataset, and success metric.
2. Measure page load/rendering, request latency, database query count, slow queries, lock waits, and memory/CPU where tools permit.
3. Capture baseline median and p95 over a documented number of representative samples.
4. Identify measured bottleneck before selecting an optimization.
5. Prefer targeted query/index improvements, bounded result sets, pagination, caching with correct invalidation, and smaller assets.
6. Re-run the same workload and report before/after values and methodology.
7. Verify correctness, authorization, cache isolation, and concurrency after optimization.
8. Record environment limitations and follow-up work.

Never fabricate timings, capacity, or bundle-size improvements. Do not add infrastructure solely to chase unmeasured optimization.
