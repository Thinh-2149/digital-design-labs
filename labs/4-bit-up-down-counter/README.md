# 4-Bit Up/Down Counter

Trace a four-bit register through up, down, hold and synchronous reset.

[Open the interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-up-down-counter/) · [View verification runs](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)

## Circuit behavior

A rising edge applies synchronous reset first, then enable. When disabled the register holds. Counting is modulo 16.

| Direction | Signals |
| --- | --- |
| Inputs | clk, reset, enable, up |
| Output | count[3:0] |

```mermaid
flowchart LR
  S[Direction and enable] --> M[Next-state logic]
  M --> R[4-bit register]
  R --> M
  R --> Q[Count]
```

## Explore the demo

Try 15 + up, 0 + down, or hold at 9. A chosen example seeds a displayed starting state and clocks one verified transition.

The browser reads values captured from the SystemVerilog testbench in vectors.json and draws the waveform from those samples.

## Reproduce the results

Run from the repository root with Icarus Verilog and Yosys installed.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench checks 128 state/control combinations. It exports vectors.json and trace.vcd. Open trace.vcd in GTKWave, or serve this folder with a local HTTP server to run the demo. The GitHub Actions artifact includes the VCD and synthesis log.
