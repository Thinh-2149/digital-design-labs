# Window Peak Detector

Track a maximum per capture window. Reading the retained maximum and resetting the window are separate operations.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/window-peak-detector/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
