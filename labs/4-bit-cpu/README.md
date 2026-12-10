# Tiny 4-Bit CPU

[Open the interactive lab on GitHub Pages](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-cpu/)

Follow each clock edge as an accumulator CPU fetches, decodes and executes a short program. The arithmetic datapath uses the original [4-Bit ALU](https://github.com/Thinh-2149/4-bit-alu/blob/main/rtl/alu4.sv) from this portfolio.

```text
PC → external program ROM → decoder → next PC and register controls
Accumulator → arithmetic unit ← immediate operand
Accumulator → zero flag → conditional branch
```

The CPU has a 4-bit program counter and accumulator. An instruction is fetched from an external combinational ROM addressed by the PC. The upper nibble selects the opcode. The lower nibble carries an immediate value or an absolute jump address. Arithmetic and the sequential PC wrap modulo 16. The zero flag reflects the current accumulator. An undefined opcode halts at its address. The demo and testbench supply three ROM programs.

| Opcode | Instruction | Effect |
| --- | --- | --- |
| 0 | LDI imm | Load the immediate into the accumulator |
| 1 | ADD imm | Add the immediate to the accumulator |
| 2 | SUB imm | Subtract the immediate from the accumulator |
| 3 | JMP addr | Jump to an absolute address |
| 4 | JZ addr | Jump when the accumulator is zero, otherwise advance |
| F | HLT | Halt and hold the current PC |

| Port | Direction | Meaning |
| --- | --- | --- |
| clk | Input | Rising-edge system clock |
| reset | Input | Active-high synchronous reset, clears PC, accumulator and halt |
| step | Input | Execute one instruction at the next rising edge when enabled |
| instruction[7:0] | Input | Instruction byte presented by the external ROM |
| pc[3:0], accumulator[3:0] | Output | ROM address and current register state |
| zero, halted | Output | Accumulator-zero flag and halt status |

## Verify and build

```sh
iverilog -g2012 -s test -o simulation alu4.sv rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv alu4.sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

The scoreboard checks all 256 operand pairs for ADD and for SUB. It also checks reset, disabled steps, PC wraparound, a countdown loop with both branch outcomes, explicit halt, and invalid-opcode halt. GitHub Actions retains `trace.vcd`, `vectors.json`, and `synthesis.txt`. The interactive lab uses samples captured by the RTL testbench.
