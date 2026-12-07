# Sticky Event Latch Bank

Retain four event flags until individually cleared. Incoming events win when set and clear coincide.

Icarus Verilog 12.0: 12 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/sticky-event-latch-bank/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
