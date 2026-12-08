# Stream Byte Gearbox

Pack low-byte-first 8-bit samples into 16-bit words. Hold a full word during backpressure and accept a new low byte on simultaneous drain.

125 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/stream-byte-gearbox/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
