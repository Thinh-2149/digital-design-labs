# Byte Strobe Merge

Patch a 32-bit register one byte at a time with four write strobes. Mask bit zero selects the least-significant byte.

119 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/byte-strobe-merge/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
