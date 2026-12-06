# Thermometer Bubble Correction

A single interior zero between asserted comparators is filled. The output is the population count; wider gaps can remain.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/thermometer-bubble-correction/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
