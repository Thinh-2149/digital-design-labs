# One-Hot State Monitor

Classify an eight-bit state vector as empty, one-hot or multi-hot. Report the state index only if valid.

Icarus Verilog 12.0: 268 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/onehot-state-monitor/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
