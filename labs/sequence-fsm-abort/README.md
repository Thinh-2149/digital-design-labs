# Sequence FSM Abort

Abort a partially matched 1011 sequence. A new match cannot use bits received before the abort.

Icarus Verilog 12.0: 28 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

Baseline RTL: https://github.com/Thinh-2149/1011-sequence-detector

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/sequence-fsm-abort/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
