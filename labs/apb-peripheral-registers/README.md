# APB Peripheral Registers

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/apb-peripheral-registers/) · [Verification runs](../../actions)

An educational 8-bit APB peripheral exposes registers at byte offsets 0x00, 0x04, and 0x08. The master holds address and write data through access. The peripheral latches a configurable delay in Setup and completes on an Access edge with PREADY high. The design uses synchronous active-high reset on the rising clock edge.

## Block diagram

```mermaid
flowchart LR
  A["APB Setup"]
  B["Wait counter"]
  C["Address decode"]
  D["Register file and response"]
  A --> B --> C --> D
```

## Signal interface

| Signal | Direction | Behavior |
| --- | --- | --- |
| psel, penable, pwrite | Input | Select, access phase and direction |
| paddr, pwdata, wait_cycles | Input | Byte offset, write data and delay |
| prdata, pready, pslverr | Output | Readback, completion and invalid-address indication |

## Verification

Read after write, wait cycles, invalid address, and unaffected neighboring registers.

The live demo uses an interactive browser model. Its recorded testbench sample table uses the Icarus Verilog VCD. GitHub Actions retains the full VCD, sample JSON, and Yosys synthesis log.

## Reproduce locally

With Icarus Verilog, Yosys and Node.js installed, run the following from this directory.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the demo with recorded RTL samples. The checked-in `index.html` also opens offline.
