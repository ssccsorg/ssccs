// SPDX-License-Identifier: CERN-OHL-P-2.0
// Copyright (c) 2026 Taeho Lee, SSCCS Initiative.
//
// See LICENSE-CERN-OHL-P-2.0.txt in this directory: the licence travels with a copy.
//
// SSCCS Projector: Negate
// proj_negate(coord) → -coord[0]
//
// RISC-V asm equivalent (observe_full.S:proj_negate):
//   ld  t0, 0(a0)
//   neg a0, t0

module proj_negate (
    input  logic [63:0] coord,
    output logic [63:0] result
);

    assign result = -coord;

endmodule
