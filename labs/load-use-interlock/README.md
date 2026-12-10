# Load-Use Interlock

Freeze PC and inject a bubble exactly when a valid consumer requires a pending load destination.

519 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/load-use-interlock/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
