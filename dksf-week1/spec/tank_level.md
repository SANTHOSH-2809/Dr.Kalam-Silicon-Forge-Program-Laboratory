# Block: tank_level
Purpose: Combinational village water-tank level indicator, LED bargraph driver, and safety-interlocked pump controller.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| level | in | 4 | 4-bit water level sensor reading (`0..15`) |
| sensor_ok | in | 1 | Active-high sensor health flag (`0` = sensor fault) |
| state | out | 2 (`tank_state_e`) | Encoded tank state (`EMPTY`, `LOW`, `HALF`, `FULL`) |
| led | out | 4 | 4-bit LED indicator pattern for the panchayat office wall |
| pump_on | out | 1 | Active-high pump control output |
| fault | out | 1 | Active-high sensor fault flag |

## Behaviour
R1. When `sensor_ok == 1'b0`, the controller shall enter fail-safe mode: `fault = 1'b1`, `pump_on = 1'b0`, `led = 4'b1010`, and `state = EMPTY`, regardless of `level`.
R2. When `sensor_ok == 1'b1`, `fault = 1'b0` and `state` / `led` map from `level` as:
   - `0-2`: `state = EMPTY`, `led = 4'b0001`
   - `3-6`: `state = LOW`, `led = 4'b0011`
   - `7-11`: `state = HALF`, `led = 4'b0111`
   - `12-15`: `state = FULL`, `led = 4'b1111`
R3. `pump_on` shall be `1'b1` if and only if `sensor_ok == 1'b1` and `state == EMPTY` (`level` in `0..2`).

## Corner cases
- Sensor fault while tank reads empty (`sensor_ok = 0, level = 0..2`): `pump_on` must remain `0` so the pump never runs blind.
- Threshold boundaries: `level = 2` vs `3` (EMPTY to LOW and pump turn-off), `6` vs `7` (LOW to HALF), `11` vs `12` (HALF to FULL), and maximum `level = 15`.

## Assumptions
- Uses `tank_state_e` enum (`EMPTY=0, LOW=1, HALF=2, FULL=3`) defined in `lib/tank_pkg.sv`.
- `level` is a 4-bit unsigned value covering the full `0..15` range without unreachable range checks.

## How it is tested
- Exhaustive check across all `2 * 16 = 32` combinations of `(sensor_ok, level)`, verifying `state`, `led`, `pump_on`, and `fault` (`128` total checks) in `tb/tb_tank_level.sv` via `python dksf_check.py --only tank_level`.

