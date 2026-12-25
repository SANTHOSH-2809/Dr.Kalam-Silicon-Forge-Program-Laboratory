# Block: adder
Purpose: Parameterized W-bit combinational adder with carry-in and carry-out.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a | in | W | First input variable(unsigned) |
| b | in | W | Second input variable(unsigned) |
| cin | in | 1 | Carry-in bit |
| sum | out | W | [w-1:0] of the width of full is assigned to result(sum) |
| cout | out | 1 | Carry-out bit (full[W]) |

## Behaviour
R1. The output `{cout, sum}` shall equal a+b+cin combinationaly for all inputs and any parameter `W >= 1`.
R2. `sum` shall hold the lower `W` bits `full[W-1:0]` of the `W+1`-bit sum.
R3. `cout` shall equal `full[W]`, asserting `1` whenever the addition overflows `W` bits.

## Corner cases
- All zeros (`a = 0, b = 0, cin = 0`) produces `sum = 0, cout = 0`.
- All ones (`a = '1, b = '1, cin = 1`) produces `sum = '1, cout = 1` (for `W = 32`: `sum = 32'hFFFFFFFF, cout = 1`).
- Carry propagation across all bits (`a = '1, b = 0, cin = 1` or `a = '1, b = 1, cin = 0`) produces `sum = 0, cout = 1`.
- Signed boundary (`32'h7FFFFFFF + 32'h1` and `32'h80000000 + 32'h80000000`) propagates carries accurately.

## Assumptions
- Parameter `W` is an integer `>= 1` (defaults to `4`; tested at `W = 4` for normal and `W = 32` for alu_adder).
- Inputs are valid 2-state logic values (`0` or `1`).

## How it is tested
- Exhaustive check at `W = 4` across all `16 * 16 * 2 = 512` input combinations in `tb/tb_adder.sv`.
- Targeted corner cases plus `1,000` random test vectors at `W = 32` (`1,518` total checks) via `python dksf_check.py --only adder`.

