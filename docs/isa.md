# cpu8 ISA Specification

- **Architecture:** 8-bit accumulator (`ACC`) Harvard core, single-cycle execution per instruction
- **Instruction Width:** 16-bit (`[15:12]` opcode, `[11:8]` reserved/unused, `[7:0]` immediate or address)
- **Reset State (`!rst_n`):** `PC = 8'h00`, `ACC = 8'h00`, `z_flag = 1'b1`, `halted = 1'b0`
- **External Ports:** `imem_addr` / `imem_data` (instruction memory), `dmem_addr` / `dmem_wdata` / `dmem_rdata` / `dmem_we` (data memory), `halted`

## Opcode Table

| Opcode (`[15:12]`) | Mnemonic | Operand (`[7:0]`) | Behavior | Flags / Notes |
| :--- | :--- | :--- | :--- | :--- |
| `4'b0001` | `LDI` | `imm` | `ACC <= imm` | Updates `z_flag`; ALU `carry` is `0` |
| `4'b0010` | `LD` | `addr` | `ACC <= dmem[addr]` | Updates `z_flag`; ALU `carry` is `0` |
| `4'b0011` | `ST` | `addr` | `dmem[addr] <= ACC` | Asserts `dmem_we` when not halted |
| `4'b0100` | `ADD` | `addr` | `ACC <= ACC + dmem[addr]` | Updates `z_flag`; ALU computes `carry` |
| `4'b0101` | `SUB` | `addr` | `ACC <= ACC - dmem[addr]` | Updates `z_flag`; ALU computes borrow/carry |
| `4'b0110` | `AND` | `addr` | `ACC <= ACC & dmem[addr]` | Updates `z_flag` |
| `4'b0111` | `OR` | `addr` | `ACC <= ACC | dmem[addr]` | Updates `z_flag` |
| `4'b1000` | `JMP` | `addr` | `PC <= addr` | Unconditional jump |
| `4'b1001` | `JZ` | `addr` | `if (z_flag) PC <= addr` | Conditional jump on zero flag |
| `4'b1111` | `HLT` | ignored | `halted <= 1'b1` | Stops `PC`, `ACC`, and `dmem_we` |
