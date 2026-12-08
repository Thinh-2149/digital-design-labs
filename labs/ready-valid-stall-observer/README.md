# Ready/Valid Stall Observer

Keep the one-entry buffer and record accepted, emitted and consecutive blocked cycles. The stall counter saturates at 15.

Baseline: [ready-valid-buffer @ ba1af7266081](https://github.com/Thinh-2149/ready-valid-buffer/tree/ba1af7266081bcc341c46065cef4be70ae76ae49).

42 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/ready-valid-stall-observer/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
