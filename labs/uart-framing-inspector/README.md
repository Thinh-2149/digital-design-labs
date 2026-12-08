# UART Framing Inspector

Observe the original receiver and count each accepted frame and framing error on the following clock.

Baseline: [uart-8n1-transceiver @ 74eb1b6b1cca](https://github.com/Thinh-2149/uart-8n1-transceiver/tree/74eb1b6b1cca5c644ed0a445e6c340760eb69d85).

404 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/uart-framing-inspector/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
