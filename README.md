# cpu8 (8-Bit Accumulator CPU)

Open-source VLSI learning project built in WSL2 Ubuntu + VS Code.

- **RTL:** `rtl/alu.v`, `rtl/cpu8_top.v` (16-bit instructions, external IMEM/DMEM ports)
- **Testbench:** `tb/cpu8_tb.v` (`iverilog` + GTKWave VCD `sim/cpu8.vcd`)
- **Synthesis:** Yosys 0.52 (`flow/synth_check.ys` -> `synth/cpu8_top_netlist.v`, `docs/synth_stat.txt`)
- **Gate-Level Sim:** Verified against `/usr/share/yosys/simlib.v` (`docs/results.md`)

## Physical Sign-Off (`sky130A` / OpenLane 2)
- **Run:** `RUN_2026-12-25_15-38-44` (78/78 stages — LVS, DRC, Antenna PASS)
- **Instances:** 277 standard cells
- **Die Area:** 6,107.64 µm²
- **Timing (@ 20 ns / 50 MHz):** Setup WS `+14.43 ns`, Hold WS `+0.34 ns` (~5.57 ns critical path)
- **Total Power:** ~0.216 mW
