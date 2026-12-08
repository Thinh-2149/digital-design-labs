# I²C Bus Clear Sequencer

Abstract open-drain recovery: sample SDA on up to nine released SCL pulses, emit STOP if SDA releases, and report failure otherwise. High phases wait for sampled SCL without a timeout.

46 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/i2c-bus-clear-sequencer/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
