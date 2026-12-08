# SPI Mode 0 Timing Divider

SPI Mode 0 with a two-system-clock half-period. Compare SCLK edges and CS setup/hold against the original one-clock cadence.

Baseline: [spi-mode-0-master @ 271b9220dcd3](https://github.com/Thinh-2149/spi-mode-0-master/tree/271b9220dcd3085da6364ca2d1315712b68c7fbc).

123 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/spi-mode0-timing-divider/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
