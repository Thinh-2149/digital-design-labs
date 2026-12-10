# Scanline Span Clipper

Clip a half-open span against a viewport and emit its visible pixel count. Empty and reversed spans return zero.

140 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/scanline-span-clipper/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
