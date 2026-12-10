# Work history

Source-only records for the DuckDB work. The directory name starts with an
underscore, so Quarto skips it: nothing here is published, listed in the sidebar,
or exposed through `llms.txt`. The published record is `../index.qmd` and
`../lattice/index.qmd`.

The records are split into two axes because the value is in their combination:

- `activities.md` records what was done, one event per row, addressed `A-NNN`.
- `insights.md` records what the foundation takes from it, addressed `I-NNN`.

An insight names the activities that produced it. That edge is the only stored
relation; the reverse index, which activities produced which insights, is
derived from it. An activity with no insight is a normal state, so the pair
matrix is sparse by design.

IDs are allocated in creation order and are never reused. Records are appended.
When a later row changes what an earlier row states, the later row cites it
rather than rewriting it.
