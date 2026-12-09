# CDC Pulse Toggle Bridge

Cross sparse events through a two-flop synchronizer and edge detector. Keep source events apart by at least the destination sampling interval.

258 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/cdc-pulse-toggle-bridge/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
