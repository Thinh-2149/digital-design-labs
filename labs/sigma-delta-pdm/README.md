# Sigma–Delta Pulse Density

The running residue turns an 8-bit level into a one-bit pulse stream. Count the ones rather than reading one bit as an amplitude.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/sigma-delta-pdm/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
