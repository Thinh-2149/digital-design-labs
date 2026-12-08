# CRC-8/SMBus Encoder & Checker

[Open the interactive lab](https://thinh-2149.github.io/digital-design-labs/labs/crc8-smbus/)

CRC-8/SMBUS polynomial 0x07, init 0x00, MSB first, no reflection, no final XOR. Clock enabled bytes in order. crc_match compares the current register with expected_crc.

## Block diagram

```mermaid
flowchart LR
  A["Input byte"] --> B["Eight MSB-first polynomial steps"]
  B --> C["CRC register"]
  C --> B
  C --> D["Equality check"]
  E["Expected CRC"] --> D
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Updates the CRC on each enabled rising edge. |
| `reset` | In | 1 | Synchronous active-high reset to 0x00. |
| `enable` | In | 1 | Accepts one input byte when high. |
| `data_in` | In | 8 | Next payload byte. |
| `expected_crc` | In | 8 | Checksum for comparison. |
| `crc` | Out | 8 | Current CRC register value. |
| `crc_match` | Out | 1 | Combinational comparison of the CRC register and expected checksum. |

## Try the lab

1. Choose **Load 123456789**. The ASCII reference payload produces CRC `0xF4`.
2. Choose **Flip bit 0 of the first byte** with the reference payload loaded. The received CRC becomes `0x8D` and the checker reports a mismatch.
3. Choose **Empty**. The CRC is the initial value `0x00`.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 176 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml).
