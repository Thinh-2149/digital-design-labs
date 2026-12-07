# Debounce Latency Meter

Measure how many consecutive contrary samples caused the last accepted transition. The existing filtered behavior is preserved.

Icarus Verilog 12.0: 43 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

Baseline RTL: https://github.com/Thinh-2149/switch-debouncer

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/debounce-latency-meter/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
