# Frame-Buffered PWM

Latch duty only at a frame boundary. A duty update mid-frame cannot shorten or lengthen the current pulse.

Icarus Verilog 12.0: 2304 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/pwm-frame-buffer/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
