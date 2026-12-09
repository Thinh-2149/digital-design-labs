# RAM Read Latency Adapter

Stage a read sample for one clock and hold the resulting byte until the consumer acknowledges it.

88 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/ram-read-latency-adapter/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
