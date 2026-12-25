# Week 1 reflection

1. The hardest bug this week and how I found it: Running Verilator lint flagged a constant comparison warning in tank_level.sv where checking level <= 15 on a 4-bit signal made the fallback branch unreachable.
2. One system-thinking moment (how my block affects others): In tank_level, ensuring pump_on stays low whenever sensor_ok is zero prevents a faulty level sensor from running the village pump dry and burning out the motor.
3. One Forge Code value I practised, with an example: I tested exhaustively and treated lint warnings as real design bugs rather than suppressing them, fixing the redundant comparison in tank_level.sv and explicit widths in adder.sv.
4. One thing I'd do differently: Next time I will write each spec markdown file before writing the RTL so all threshold boundaries, widths, and corner cases are locked down upfront.
5. Hours spent: live 4  lab 2  reading 0.5

