# Dual-Clock FIFO

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/dual-clock-fifo/) · [Verification runs](../../actions)

The 8-byte FIFO uses separate read and write clocks, local Gray-coded pointers and two-flop synchronization in each direction. Full is local to write; empty is local to read. Hold both domains in reset across their respective edges before starting traffic. The two domains use synchronous active-high resets.

## Block diagram

```mermaid
flowchart LR
  A["Write domain"]
  B["8-byte storage"]
  C["Read domain"]
  D["Registered output"]
  A --> B --> C --> D
```

## Signal interface

| Signal | Direction | Behavior |
| --- | --- | --- |
| write_clk, write_reset, write_enable, write_data | Input | Write domain controls and byte |
| read_clk, read_reset, read_enable | Input | Read domain controls |
| full, empty | Output | Write-domain full and read-domain empty |
| read_data, read_valid | Output | Registered byte and read strobe |

## Verification

Stalled reader fills the queue, 80 ordered bytes traverse the FIFO, both pointers wrap, and empty is reached again.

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
