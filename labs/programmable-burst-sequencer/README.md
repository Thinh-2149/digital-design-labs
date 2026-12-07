# Programmable Burst Sequencer

Load a pulse count, pause output, or cancel a burst. Busy requests do not overwrite it.

Icarus Verilog 12.0: 16 self-checking vectors. CSV and VCD were generated from simulation.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/programmable-burst-sequencer/) · [CI artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
