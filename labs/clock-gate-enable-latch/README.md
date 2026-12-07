# Clock Gate Enable Latch

Change enables while the clock is high and compare the held enable with the output. This is a functional latch model, without timing characterization.

Icarus Verilog 12.0: 15 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/clock-gate-enable-latch/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
