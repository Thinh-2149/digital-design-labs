# Prescaled Event Counter

Emit one pulse for every four qualified events. Idle cycles keep the fractional event count.

Icarus Verilog 12.0: 34 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/prescaled-event-counter/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
