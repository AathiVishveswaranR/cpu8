# cpu8 (8-Bit Accumulator CPU)

Open-source VLSI learning project built in WSL2 Ubuntu + VS Code.

- **RTL:** `rtl/alu.v`, `rtl/cpu8_top.v` (16-bit instructions, external IMEM/DMEM ports)
- **Testbench:** `tb/cpu8_tb.v` (`iverilog` + GTKWave VCD `sim/cpu8.vcd`)
- **Synthesis:** Yosys 0.52 (`flow/synth_check.ys` -> `synth/cpu8_top_netlist.v`, `docs/synth_stat.txt`)
- **Gate-Level Sim:** Verified against `/usr/share/yosys/simlib.v` (`docs/results.md`)
