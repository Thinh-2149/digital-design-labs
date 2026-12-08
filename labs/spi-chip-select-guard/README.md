# SPI Chip Select Guard

Require three idle clock samples after a selected interval before the arbiter can begin another transaction.

22 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/spi-chip-select-guard/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
