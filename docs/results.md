# cpu8 Verification & Synthesis Log
- RTL sim (iverilog, includes SUB/JZ/JMP/rollover/AND/OR/loop): PASS (halted=1, dmem[0x10]=15, dmem[0x11]=0x00, dmem[0x12]=0x67, dmem[0x13]=15, i=0)
- Yosys 0.52 generic stat: 307 cells (18 FFs, 0 latches)
- Gate-level sim (simlib.v): PASS (halted=1, dmem[0x10]=15, dmem[0x11]=0x00, dmem[0x12]=0x67, dmem[0x13]=15, i=0)
