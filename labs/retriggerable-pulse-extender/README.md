# Retriggerable Pulse Extender

Hold the output for four cycles per trigger. Retriggering restarts its countdown.

Icarus Verilog 12.0: 26 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/retriggerable-pulse-extender/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
