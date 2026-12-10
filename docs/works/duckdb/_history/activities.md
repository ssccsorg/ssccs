# Activities

One row per event. The branch is `duckdb/main` at `68f07121dea` plus seven
commits; hashes below are on that branch unless marked as `ssccs@`.

| ID | Date | Activity | Evidence |
| :--- | :--- | :--- | :--- |
| A-001 | 2026-12-03 | Implemented the intersection of single-column ART scans for multi-filter queries, in `TableScanInitGlobal`. | `0516e05`, `src/function/table/table_scan.cpp` |
| A-002 | 2026-12-03 | Measured the intersection against the one-ART path on a 100M-row table where the scan cannot prune. | `fccb8ca`, `benchmark/micro/index/point/multi_filter_index_intersection.benchmark`: 1.99x count, 3.05x payload |
| A-003 | 2026-12-10 | Left the compound-ART direction as a named FIXME instead of implementing it. | `fcff4a1` |
| A-004 | 2026-12-10 | Split the benchmark to one query per file, as the runner requires. | `6dd634a` |
| A-005 | 2026-12-10 | Pinned `total_rows_scanned` at 1, 2, and 0, with 10 for the duplicate-id case. | `b0132e1`, `test/sql/index/art/scan/test_art_multi_filter_intersection.test` |
| A-006 | 2026-12-10 | Skipped a second ART carrying the same filter expression, so it cannot spend budget without narrowing. | `50a2ea9` |
| A-007 | 2026-12-10 | Charged aborted probes against the shared row-ID budget. | `b8f876e` |
| A-008 | 2026-12-10 | Rebased onto `duckdb/main` and resolved the `TableScanInitGlobal` conflict; both call sites adopt upstream's `ColumnFilterCount()`. | base `68f07121dea`, 7 ahead, 0 behind |
| A-009 | 2026-12-10 | Answered and resolved five inline review threads. The review reports no wrong results across 19,200 randomized multi-filter queries. | upstream PR review `6271418003`, state `COMMENTED`, five threads resolved |
| A-010 | 2026-12-10 | Corrected the PR description, which asserted a `FilterCount() == 1` gate absent from current main. Upstream #28544, "Apply residual filters to ART index scans of AND filters", merged on 2026-11-25. | review `6271418003`, body edit |
| A-011 | 2026-12-10 | Re-measured both suites on a binary rebuilt at head: `test/sql/index/*` 205 passed and 1 skipped, `test/sql/join/*` 257 passed and 4 skipped. The description carried 157 and 221. | local release build |
| A-012 | 2026-12-10 | Rebuilt the test extension: `loadable_extension_demo` was built for v0.0.1 and could not load, failing `duckdb_index_types.test`. | that test passes after the rebuild |
| A-013 | 2026-12-10 | Recorded the intersection as an upstream proposal on the published work pages and removed three restatements. | `ssccs@55ebe69` |
