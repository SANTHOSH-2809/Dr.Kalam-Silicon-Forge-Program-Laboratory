# Block: mux4
Purpose: Parameterized W-bit 4-to-1 combinational multiplexer.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| d0 | in | W | Data input selected when `sel == 2'b00` |
| d1 | in | W | Data input selected when `sel == 2'b01` |
| d2 | in | W | Data input selected when `sel == 2'b10` |
| d3 | in | W | Data input selected when `sel == 2'b11` |
| sel | in | 2 | 2-bit select input |
| y | out | W | Selected data output |

## Behaviour
R1. The output `y` shall equal `d0` when `sel == 2'b00`.
R2. The output `y` shall equal `d1` when `sel == 2'b01`.
R3. The output `y` shall equal `d2` when `sel == 2'b10`.
R4. The output `y` shall equal `d3` when `sel == 2'b11`.
R5. The selection logic shall be purely combinational using `always_comb` and `case (sel)` with no inferred latches.

## Corner cases
- All-zero and all-one data patterns on unselected inputs must not leak onto `y`.
- Every select value (`0, 1, 2, 3`) is exercised first in sequence, including rapid transitions between channels.
- Non-2-state `sel` values (in simulation) fall into `default: y = '0` safely.

## Assumptions
- Parameter `W` is an integer `>= 1` (defaults to `8`).
- `sel` is a 2-bit unsigned select signal (`0..3`).

## How it is tested
- Tested in `tb/tb_mux4.sv` at `W = 8` by checking all four select values initially followed by random vectors (`1,000` total checks) via `python dksf_check.py --only mux4`.

