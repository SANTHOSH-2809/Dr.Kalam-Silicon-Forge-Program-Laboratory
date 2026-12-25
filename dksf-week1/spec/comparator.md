# Block: comparator
Purpose: Parameterized W-bit combinational magnitude comparator supporting unsigned and two's-complement signed inputs.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a | in | W | First W-bit operand |
| b | in | W | Second W-bit operand |
| is_signed | in | 1 | Mode select: `0` = unsigned, `1` = two's-complement signed |
| lt | out | 1 | High when `a < b` |
| eq | out | 1 | High when `a == b` |
| gt | out | 1 | High when `a > b` |

## Behaviour
R1. Exactly one of `{lt, eq, gt}` shall be `1'b1` for every valid input combination (outputs are mutually exclusive and one-hot).
R2. When `is_signed == 1'b0`, `a` and `b` are compared as unsigned `W`-bit integers: `lt = (a < b)`, `eq = (a == b)`, `gt = (a > b)`.
R3. When `is_signed == 1'b1`, `a` and `b` are compared as `W`-bit two's-complement signed integers (`$signed(a)` vs `$signed(b)`).

## Corner cases
- Equal values (`a == b`), including `0` vs `0` and all-ones vs all-ones, always set `eq = 1, lt = 0, gt = 0` in both signed and unsigned modes.
- Sign-bit boundary in signed mode: e.g. for `W = 4`, `4'b1111` (`-1`) < `4'b0001` (`+1`), and `4'b1000` (`-8`) < `4'b0111` (`+7`), whereas in unsigned mode `4'b1111` (`15`) > `4'b0001` (`1`) and `4'b1000` (`8`) > `4'b0111` (`7`).

## Assumptions
- Parameter `W` is an integer `>= 1` (defaults to `4`).
- Inputs `a`, `b`, and `is_signed` are valid 2-state logic values.

## How it is tested
- Exhaustive test at `W = 4` over all `2 * 16 * 16 = 512` combinations of `(is_signed, a, b)` in `tb/tb_comparator.sv` via `python dksf_check.py --only comparator`.

