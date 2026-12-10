# Work history

Source records for the DuckDB work. Quarto does not render this directory: the
files are not pages, and nothing here appears in the sidebar or in `llms.txt` on
its own. The content is published through `../history/index.qmd`, which includes
both records, so the page and these files cannot diverge.

- `activities.md` records what was done, one event per row, addressed `A-NNN`.
- `insights.md` records what the foundation takes from it, addressed `I-NNN`.

An insight names the activities that produced it. That edge is the only stored
relation; the reverse index is derived from it.

IDs are allocated in creation order and are never reused. Records are appended.
When a later row changes what an earlier row states, the later row cites it
rather than rewriting it.
