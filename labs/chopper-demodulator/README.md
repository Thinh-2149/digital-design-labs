# Chopper Demodulator

Flip sample polarity on alternating chop phases, then accumulate. A constant offset cancels over two phases when their dwell times match.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/chopper-demodulator/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
