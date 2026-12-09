# FIFO Watermark Monitor

Maintain bounded accepted depth for an eight-slot queue. Flag almost-empty at two and almost-full at six.

136 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/sync-fifo-watermark/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
