# Overlapping 1011 Sequence Detector

Feed a bit stream into a four-state SystemVerilog detector and find overlapping matches.

[Open the interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/1011-sequence-detector/) · [View verification runs](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)

## Circuit behavior

Each rising edge consumes one bit. States keep the longest suffix that is also a prefix of 1011. A match pulses for the completing edge, and trailing 1 can begin the next match. Reset clears progress and any pulse.

| Direction | Signals |
| --- | --- |
| Inputs | clk, reset, bit_in |
| Outputs | state[1:0], match_pulse |

```mermaid
flowchart LR
  B[Serial bit] --> N[Transition logic]
  N --> S[Prefix state register]
  S --> N
  N --> P[Match pulse register]
```

## Explore the demo

Replay 1011011 for two overlapping matches, 1011 for one, or 1100 for no match. You can feed bits manually or replay arbitrary input.

The browser reads values captured from the SystemVerilog testbench in vectors.json and draws the waveform from those samples.

## Reproduce the results

Run from the repository root with Icarus Verilog and Yosys installed.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench checks 256 exhaustive streams and reset checks. It exports vectors.json and trace.vcd. Open trace.vcd in GTKWave, or serve this folder with a local HTTP server to run the demo. The GitHub Actions artifact includes the VCD and synthesis log.
