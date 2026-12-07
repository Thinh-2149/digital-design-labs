# Capture/Compare Timer

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/capture-compare-timer/) · [Verification runs](../../actions)

A 16-bit counter increments modulo 65536. An enabled tick compares the incremented count and captures that value when a sampled input edge rises. A load initializes the counter, including near-wrap scenarios. The capture input is synchronous to the timer clock. The design uses synchronous active-high reset on the rising clock edge.

## Block diagram

```mermaid
flowchart LR
  A["Clock and load"]
  B["16-bit counter"]
  C["Capture and compare"]
  D["Timestamp and flags"]
  A --> B --> C --> D
```

## Signal interface

| Signal | Direction | Behavior |
| --- | --- | --- |
| enable, load, load_count | Input | Run or set the counter |
| capture_in, compare_count | Input | Synchronous pulse and match threshold |
| count, capture_value | Output | Current count and captured timestamp |
| capture_valid, compare_flag | Output | One-tick capture and compare indications |

## Verification

Capture around wrap, compare at zero, capture and compare on the same tick, and hold.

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
