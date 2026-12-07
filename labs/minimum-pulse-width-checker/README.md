# Minimum Pulse Width Checker

Report pulse width on a falling edge. Qualify runs of at least three samples, with the width field saturating at 15.

Icarus Verilog 12.0: 43 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/minimum-pulse-width-checker/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
