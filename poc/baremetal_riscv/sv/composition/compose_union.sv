// SPDX-License-Identifier: CERN-OHL-P-2.0
// Copyright (c) 2026 Taeho Lee, SSCCS Initiative.
//
// See LICENSE-CERN-OHL-P-2.0.txt in this directory: the licence travels with a copy.
//
// SSCCS Composition: Union (∪)
// C = C₁ ∨ C₂
//
// RISC-V asm equivalent (observe_full.S:compose_or_fast):
//   call fa(coord) → C₁
//   call fb(coord) → C₂
//   or  a0, t0, t1    // C₁ ∨ C₂
//
// Synthesis: purely combinational. Each constraint module is
// instantiated in parallel; their outputs are ORed.

module compose_union #(
    parameter int NUM_CONSTRAINTS = 2
) (
    input  logic [NUM_CONSTRAINTS-1:0] constraint_results,
    output logic                    result
);

    assign result = |constraint_results;

endmodule
