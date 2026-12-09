# Dual-Clock FIFO Ratio Lab

Reuses the original eight-entry FIFO. Verify data order and flags at three write/read clock ratios with a queue and independent pointer model.

Original: [dual-clock-fifo @ d6b1dbbced79](https://github.com/Thinh-2149/dual-clock-fifo/tree/d6b1dbbced79b1c3c9afebf55be34884455b85f4).

705 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/dual-clock-fifo-ratio-lab/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
