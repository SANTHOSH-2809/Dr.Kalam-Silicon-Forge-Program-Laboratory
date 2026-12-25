# Debug log - Week 1

## Bug 1: Adder Carry Generation
Date: 2026-12-25    Block: adder    Found by: Simulation
Symptom: Carry-out was not generated correctly for certain input combinations.
Hypothesis: The addition expression was losing the carry bit due to operand sizing.
Root cause: Arithmetic operands were not explicitly extended to the required width.
Fix: Zero-extended both operands and carry-in explicitly before addition.
Proof: Adder simulation passed 1518/1518 checks with zero lint warnings.
Lesson: Explicitly manage arithmetic widths to preserve carry information.

## Bug 2: Signed Comparator Logic
Date: 2026-12-25    Block: comparator    Found by: Simulation
Symptom: Signed comparison produced incorrect less-than and greater-than outputs.
Hypothesis: The signed comparison operators were incorrectly assigned.
Root cause: The signed comparison conditions were reversed.
Fix: Corrected the `$signed(a) < $signed(b)` and `$signed(a) > $signed(b)` expressions.
Proof: Comparator simulation passed 512/512 checks.
Lesson: Verify signed and unsigned comparison behavior independently.

## Bug 3: 4-to-1 Multiplexer
Date: 2026-12-25    Block: mux4    Found by: Simulation
Symptom: Output remained zero instead of selecting the expected input.
Hypothesis: The selection logic was incomplete.
Root cause: The multiplexer output was not correctly assigned for every select combination.
Fix: Implemented complete `always_comb` and `case` selection logic with a default assignment.
Proof: Mux4 simulation passed 1000/1000 checks in dksf_check.py.
Lesson: Combinational logic must cover every possible input condition.

## Bug 4: NAND-Based Gate Golf
Date: 2026-12-25    Block: xor_n, mux2_n, fa_n    Found by: Simulation and lint
Symptom: Gate-golf checks reported missing NAND2 instances, incorrect outputs and unsupported gate instances.
Hypothesis: The initial implementations did not follow the NAND2-only structural requirement.
Root cause: Required gate-level connections were incomplete or used unsupported instances.
Fix: Implemented the XOR, 2-to-1 mux and full adder using direct NAND2 instantiations.
Proof: Gate-golf simulation passed 24/24 checks with xor_n=5, mux2_n=4, fa_n=9.
Lesson: Structural RTL must satisfy both functional behavior and implementation constraints.

## Bug 5: Tank-Level Controller
Date: 2026-12-25    Block: tank_level    Found by: Simulation and lint
Symptom: Incorrect LED outputs, pump control and Verilator CMPCONST lint warning at line 46.
Hypothesis: The state decoding and upper-bound boundary conditions were not handled correctly.
Root cause: Incorrect binary literal sizing, a misspelled signal name, and redundant `level <= 15` range checking on a 4-bit signal.
Fix: Corrected the binary literals, signal name, state decoding and replaced `else if(level <= 15)` and unreachable `else` with a single `else` branch.
Proof: Tank-level simulation passed 128/128 checks with 0 lint warnings.
Lesson: Check signal names, bit widths, boundary conditions and default assignments in combinational logic.

