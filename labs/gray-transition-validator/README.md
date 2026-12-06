# Gray Transition Validator

Compare two successive Gray words. A hold or one changing bit passes. Multiple differences raise a flag; this is a monitor, not a synchronizer.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/gray-transition-validator/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
