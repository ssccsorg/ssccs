// SPDX-License-Identifier: CERN-OHL-P-2.0
// Copyright (c) 2026 Taeho Lee, SSCCS Initiative.
//
// See LICENSE-CERN-OHL-P-2.0.txt in this directory: the licence travels with a copy.
//
// SSCCS Composition: Product (×) for 2×1D
// C((x,y)) = C₁(x) ∧ C₂(y)
//
// RISC-V asm equivalent (observe_full.S:compose_product_2d):
//   left  = coord[0]; call fa(left)  → C₁
//   right = coord[1]; call fb(right) → C₂
//   and a0, t0, t0    // C₁ ∧ C₂
//
// Synthesis: 2 constraint modules in parallel + AND gate

module compose_product_2d (
    input  logic        c1_result,
    input  logic        c2_result,
    output logic        result
);

    assign result = c1_result && c2_result;

endmodule
