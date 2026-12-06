# 8-Bit Unsigned Restoring Divider

[Open the interactive lab](https://thinh-2149.github.io/digital-design-labs/labs/8-bit-restoring-divider/)

start latches unsigned operands when idle. Eight more edges produce quotient and remainder. done pulses for one edge. A zero divisor completes immediately with the error flag set and numeric outputs cleared.

## Block diagram

```mermaid
flowchart LR
  A["Dividend and divisor"] --> B["Operand registers"]
  B --> C["Shift and trial subtraction"]
  C --> D["Quotient and remainder registers"]
  D --> C
  E["Start and cycle control"] --> D
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Advances one quotient bit per rising edge while busy. |
| `reset` | In | 1 | Synchronous active-high reset. Clears state, outputs, and flags. |
| `start` | In | 1 | Accepts the input operands on a rising edge while idle. |
| `dividend`, `divisor` | In | 8 each | Unsigned operands. |
| `quotient`, `remainder` | Out | 8 each | Running quotient and remainder. Valid as a completed result when done pulses. |
| `busy` | Out | 1 | Indicates an active nonzero-divisor calculation. |
| `done` | Out | 1 | Pulses on the last iteration or immediately upon accepting a zero divisor. |
| `divide_by_zero` | Out | 1 | Records whether the last accepted divisor was zero. Clears on reset or acceptance of a nonzero divisor. |

## Try the lab

1. Choose **5 ÷ 9**. The quotient is `0` and the remainder is `5`.
2. Choose **144 ÷ 12**. The quotient is `12` and the remainder is `0`.
3. Choose **Divide by zero**. The error flag is asserted and both numeric outputs are cleared.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 712 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/8-bit-restoring-divider/actions/runs/46258971324).
