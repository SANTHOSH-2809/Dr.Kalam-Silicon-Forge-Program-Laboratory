# Block: decoder
Purpose: Combinational 3-to-8 one-hot decoder with active-high enable.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| en | in | 1 | Active-high enable signal |
| a | in | 3 | 3-bit binary input index |
| y | out | 8 | One-hot decoded output vector |

## Behaviour
R1. When `en == 1'b1`, `y` shall have exactly one bit asserted such that `y == (8'b1 << a)` (`y[a] == 1'b1` and all other bits `0`).
R2. When `en == 1'b0`, `y` shall equal `8'b0000_0000` regardless of `a`.
R3. The block shall be purely combinational (`always_comb`), assigning all bits of `y` on every execution path so no latch is inferred.

## Corner cases
- Transitioning from `en = 1` to `en = 0` immediately after any `a` (`0..7`) must clear `y` to `8'b0000_0000` without holding the previous decoded bit.
- Minimum and maximum index inputs (`a = 3'd0` giving `8'b0000_0001`, and `a = 3'd7` giving `8'b1000_0000`).

## Assumptions
- `a` is a 3-bit binary index (`0` to `7`).
- `en` and `a` are valid 2-state logic values.

## How it is tested
- Exhaustive enable/disable toggle check across all 8 values of `a` (`16` checks) plus `1,000` random vectors (`1,016` total checks) in `tb/tb_decoder.sv` via `python dksf_check.py --only decoder`.

