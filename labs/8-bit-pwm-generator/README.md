# 8-Bit PWM Generator

Compare the live output of a 256-tick PWM period across the full duty range.

[Open the interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/8-bit-pwm-generator/) · [View verification runs](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)

## Circuit behavior

A rising clock edge increments the phase modulo 256, or resets it to zero. PWM is high while phase is below duty. The 9-bit duty input represents both endpoints, including 256/256. Hold it steady for a full period to measure the selected duty.

| Direction | Signals |
| --- | --- |
| Inputs | clk, reset, duty[8:0] (0–256) |
| Outputs | phase[7:0], pulse |

```mermaid
flowchart LR
  C[Clock and reset] --> P[8-bit phase register]
  P --> K[Less-than comparator]
  D[9-bit duty] --> K
  K --> O[PWM pulse]
```

## Explore the demo

Select 0%, 25%, 50%, or 100%. Move the phase control to inspect individual ticks. Duty changes are presented as separate complete simulated periods.

The browser reads values captured from the SystemVerilog testbench in vectors.json and draws the waveform from those samples.

## Reproduce the results

Run from the repository root with Icarus Verilog and Yosys installed.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench checks 65,792 phase/duty samples. It exports vectors.json and trace.vcd. Open trace.vcd in GTKWave, or serve this folder with a local HTTP server to run the demo. The GitHub Actions artifact includes the VCD and synthesis log.
