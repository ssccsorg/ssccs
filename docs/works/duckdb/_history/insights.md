## Insights for SSCCS

Each entry states what the foundation takes from the work and names the
activities that produced it. The activity axis is `activities.md`.

- I-001 The number a work reports is a function of the baseline it declares. The
  same measurement is 30x against a table scan and 1.99x against the one-ART
  path.
  Source: A-002, A-010.
  Applies to: reporting. A gain is meaningful beside the incumbent it removes,
  and the incumbent moves with upstream.

- I-002 A claim about an external codebase carries the version it was checked
  against. The single-filter gate was removed upstream on 2026-11-25, and a
  description written afterwards still asserted it.
  Source: A-010, A-013.
  Applies to: every external claim, and the gate date recorded beside the
  measurement.

- I-003 Review can falsify the framing while the code stands. The implementation
  survived 19,200 randomized queries; the description did not survive reading.
  Source: A-009, A-010.
  Applies to: the review surface is part of the artifact.

- I-004 A primitive transfers where the indirection it removes is separable. The
  intersection needed its closed form applied to row-ID sets, with no lattice,
  no coordinate, and no table-format change.
  Source: A-001.
  Applies to: how a primitive is offered to an external project. The smallest
  separable piece is the entry point.

- I-005 Where the fallback is a correct scan, performance is decided by budgets.
  A shared row-ID budget and a probe factor of two separate an access path from a
  scan with extra steps.
  Source: A-006, A-007.
  Applies to: any optimization offered to a system that can fall back.

- I-006 Acceptance of a first contribution is social before it is technical. The
  workflow approval and the human review decide the merge; the measurement
  decides whether the artifact stands alone.
  Source: A-008, A-009.
  Applies to: planning a work whose return is the validation. A measured
  artifact keeps its value outside the merge outcome.

- I-007 A failing test is evidence only after the artifact it loads is checked.
  One failure came from an extension built for an earlier version.
  Source: A-012.
  Applies to: attributing a failure before accepting it.
