# ADC Offset Calibrator

Subtract a signed calibration code and clamp to the 8-bit signed ADC range. Inspect offset cancellation and both rails.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/adc-offset-calibrator/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
